package hiresenseapp.pojo;

public class ApplicationPojo {

	private int id;
	private int UserId;
	private int JobId;
	private String resumePath;
	private double score;
	private String status;
	private String appliedAt;

	public ApplicationPojo(int id, int userid, int jobid, String resumePath, double score, String status,
			String appliedAt) {
		
		this.id = id;
		this.UserId = userid;
		this.JobId = jobid;
		this.resumePath = resumePath;
		this.score = score;
		this.status = status;
		this.appliedAt = appliedAt;
	}

	public ApplicationPojo() {

	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public int getUserId() {
		return UserId;
	}

	public void setUserId(int userid) {
		this.UserId = userid;
	}

	public int getJobId() {
		return JobId;
	}

	public void setJobId(int jobid) {
		this.JobId = jobid;
	}

	public String getResumePath() {
		return resumePath;
	}

	public void setResumePath(String resumePath) {
		this.resumePath = resumePath;
	}

	public double getScore() {
		return score;
	}

	public void setScore(double score) {
		this.score = score;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public String getAppliedAt() {
		return appliedAt;
	}

	public void setAppliedAt(String appliedAt) {
		this.appliedAt = appliedAt;
	}

}
