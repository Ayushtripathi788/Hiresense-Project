package hiresenseapp.pojo;

public class ResumeAnalysisLogsPojo {

	private int id;
	private int userid;
	private String JsonResult;
	private String createdAt;

	public ResumeAnalysisLogsPojo(int id, int userid, String jsonResult, String createdAt) {

		this.id = id;
		this.userid = userid;
		JsonResult = jsonResult;
		this.createdAt = createdAt;
	}

	public ResumeAnalysisLogsPojo() {

	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public int getUserid() {
		return userid;
	}

	public void setUserid(int userid) {
		this.userid = userid;
	}

	public String getJsonResult() {
		return JsonResult;
	}

	public void setJsonResult(String jsonResult) {
		this.JsonResult = jsonResult;
	}

	public String getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(String createdAt) {
		this.createdAt = createdAt;
	}

}
