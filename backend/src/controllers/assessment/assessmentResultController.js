
const pool = require('../../config/db');

// Helper: calculate percentage using the actual question marks
const calculatePercentage = (score, questions) => {
    if (!Array.isArray(questions) || questions.length === 0) {
        return null;
    }

    const totalMarks = questions.reduce(
        (total, question) => {
            return total + (Number(question.marks) || 0);
        },
        0
    );

    if (totalMarks <= 0 || score === null || score === undefined) {
        return null;
    }

    return Number(
        ((Number(score) / totalMarks) * 100).toFixed(2)
    );
};

const parseQuestions = (questions) => {
    return typeof questions === 'string'
        ? JSON.parse(questions)
        : questions;
};


const getAssessmentResult = async (req, res) => {
    try {
        const freelancerUserId = req.user.id;
        const assessmentId = req.params.id;

        const [profiles] = await pool.execute(
            `
            SELECT id
            FROM freelancer_profiles
            WHERE user_id = ?
            `,
            [freelancerUserId]
        );

        if (profiles.length === 0) {
            return res.status(404).json({
                success: false,
                message: 'Freelancer profile not found'
            });
        }

        const freelancerId = profiles[0].id;

        const [assessments] = await pool.execute(
            `
            SELECT
                a.id,
                a.assessment_type,
                a.skill_id,
                s.name AS skill_name,
                a.score,
                a.communication_score,
                a.started_at,
                a.completed_at,
                a.expires_at,
                a.status
            FROM assessments a
            JOIN skills s
                ON s.id = a.skill_id
            WHERE a.id = ?
              AND a.freelancer_id = ?
            LIMIT 1
            `,
            [assessmentId, freelancerId]
        );

        if (assessments.length === 0) {
            return res.status(404).json({
                success: false,
                message: 'Assessment not found'
            });
        }

        const assessment = assessments[0];

        const [questionRows] = await pool.execute(
            `
            SELECT questions
            FROM assessment_questions
            WHERE assessment_id = ?
            LIMIT 1
            `,
            [assessmentId]
        );

        let percentage = null;

        if (questionRows.length > 0) {
            const questions = parseQuestions(
                questionRows[0].questions
            );

            percentage = calculatePercentage(
                assessment.score,
                questions
            );
        }

        return res.status(200).json({
            success: true,
            assessment: {
                id: assessment.id,
                assessment_type: assessment.assessment_type,
                skill: {
                    id: assessment.skill_id,
                    name: assessment.skill_name
                },
                score: assessment.score,
                percentage,
                communication_score: assessment.communication_score,
                started_at: assessment.started_at,
                completed_at: assessment.completed_at,
                expires_at: assessment.expires_at,
                status: assessment.status
            }
        });

    } catch (error) {
        console.error('Get assessment result error:', error);

        return res.status(500).json({
            success: false,
            message: 'Failed to fetch assessment result'
        });
    }
};


const getAssessmentHistory = async (req, res) => {
    try {
        const freelancerUserId = req.user.id;

        const [profiles] = await pool.execute(
            `
            SELECT id
            FROM freelancer_profiles
            WHERE user_id = ?
            `,
            [freelancerUserId]
        );

        if (profiles.length === 0) {
            return res.status(404).json({
                success: false,
                message: 'Freelancer profile not found'
            });
        }

        const freelancerId = profiles[0].id;

        // Get all assessments
        const [assessments] = await pool.execute(
            `
            SELECT
                a.id,
                a.assessment_type,
                a.skill_id,
                s.name AS skill_name,
                a.score,
                a.communication_score,
                a.started_at,
                a.completed_at,
                a.expires_at,
                a.status
            FROM assessments a
            JOIN skills s
                ON s.id = a.skill_id
            WHERE a.freelancer_id = ?
            ORDER BY a.started_at DESC
            `,
            [freelancerId]
        );

        // Fetch all assessment questions in one query
        const assessmentIds = assessments.map(
            assessment => assessment.id
        );

        let questionsMap = {};

        if (assessmentIds.length > 0) {
            const placeholders = assessmentIds
                .map(() => '?')
                .join(',');

            const [questionRows] = await pool.execute(
                `
                SELECT
                    assessment_id,
                    questions
                FROM assessment_questions
                WHERE assessment_id IN (${placeholders})
                `,
                assessmentIds
            );

            questionRows.forEach(row => {
                questionsMap[row.assessment_id] =
                    parseQuestions(row.questions);
            });
        }

        // Add percentage to every assessment
        const assessmentHistory = assessments.map(
            assessment => {
                const questions =
                    questionsMap[assessment.id];

                const percentage = questions
                    ? calculatePercentage(
                        assessment.score,
                        questions
                    )
                    : null;

                return {
                    id: assessment.id,
                    assessment_type: assessment.assessment_type,

                    skill: {
                        id: assessment.skill_id,
                        name: assessment.skill_name
                    },

                    skill_name: assessment.skill_name,

                    score: assessment.score,
                    percentage,

                    communication_score:
                        assessment.communication_score,

                    started_at: assessment.started_at,
                    completed_at: assessment.completed_at,
                    expires_at: assessment.expires_at,
                    status: assessment.status
                };
            }
        );

        return res.status(200).json({
            success: true,
            count: assessmentHistory.length,
            assessments: assessmentHistory
        });

    } catch (error) {
        console.error('Get assessment history error:', error);

        return res.status(500).json({
            success: false,
            message: 'Failed to fetch assessment history'
        });
    }
};


module.exports = {
    getAssessmentResult,
    getAssessmentHistory
};
