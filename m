Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994043;
	b=NoVGIxBgHO1Fzx2rTw8iI515ZZZiy5iSn1Y6dLOaphPhDvMfnb6Xcl8NjRbe9Wos8IG+
	 8opR2eyLHQpTgqTfd91os2gc2nrsW/7xRTvoHP1M0aPYmJzMANfqPsLt5hZrne9m2x1Sw
	 Q/dgkcFIX6jj4G7UAxogAEAvfpi28Q4aC4Uq/DKNv9SzxLduUK479LOwKL8LcATylMc1c
	 TwRAV82CuUmfkj9a4ZEDTXXZHD6yh54njJBOvvDgGkfXz4Hc5Lu+nPRjb5LJ1xAiASJqU
	 M6HtP9n6J0C7symRxr5fHQNQFW/dXCBAl7SjVVzlr5QBLClW32fqiavlKl+xeDzXiVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994043;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TYUf37h6hFN3qXn4whyyhQqrB7qrpKu460SJBsg+/CE=;
	b=HXwnIMvv1sB54inJeK5I8OlaRkoh9mbVEq0GkwihXVxMIoxeq2C7tMEB/xfZP4QHaWnP
	 /JKxji7Wl6Pawppu38/BD8EaB3fJ6KboZ4jp3tuFWR95nWrKHgtKz32XmrXHMd8uVTKba
	 /vHjqMRz/8bpe2iSksbj2tPIJ5EsfaixDnt08vt6qXHx+YUG9T7d5DxXCyXkZAtfyKjtB
	 Zbx1ghnQswQrHSQu0N5piiRp2IUq6s9+upwBeLDX/3APNgqvdAsdlHnd4BYZnXwLdHndG
	 AeeG8A6j7veko4yvY9CW1v0w+kpzLSqewfVx3MuFcZLcoyjctyfO8rORlpXbY+XJ8wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BpwS4N0y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gdb2MkfE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACAC0606A327
	for <linux-scsi@vger.kernel.org>; Fri, 11 Dec 2026 13:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACAC0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BpwS4N0y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gdb2MkfE
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5F91483838
	for <linux-scsi@vger.kernel.org>; Fri, 11 Dec 2026 13:00:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=TYUf37h6hFN3qXn4whyyhQqrB7qrpKu460S
	JBsg+/CE=; b=BpwS4N0yAj8W6j6xpTOt2OdjzHrK/F0BZvNm7ZKX+7NF0EupXb0
	NGp6V+WDpVR4SO0Qplu5cPoGgzes+W35MMHz0Q5I7yr2X+nmDwgy8ovR8J6T4qef
	7fb2h9j4/F8DTVFxavsi306JnMmek8jCUA9bfYfQ70K75pQNnkgcgoRGK4xwqys1
	JIMwWMrUndaQlmdeEVBmfXLd4a72TFwrdQq8zFaSaUYDwgCqu2rVJmHkeDtnGqh+
	Q7pj3Sqe8QnOnmYIWCUz7osbYTFXdntHvjzpC0ib9xzLw1ILCVa/WbMPh9AT8voi
	2JV1EKRKDwf1jEdk22/SqBNzAvHmGAeM4XA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhbm7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Fri, 11 Dec 2026 13:00:41 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so1167659a91.1
        for <linux-scsi@vger.kernel.org>; Fri, 11 Dec 2026 05:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994040; x=1797598840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TYUf37h6hFN3qXn4whyyhQqrB7qrpKu460SJBsg+/CE=;
        b=Gdb2MkfEOkyQ+7h/+lT3yF2InK/vYKHIQUKrrnGGYAybbTN/yAzeRyPfdGBtEcAnCV
         mjHTFNV8fr0m592oGNcmo8CykG1XsXC5yWSZkoYHdcy972/sRESD3/zTYUb9eJAexUQT
         j25gduWyXLWvgLmAALXheoL6p7rmv1D7QHIEbwPEWtJehfY4NcbluZadXHc3TomVyLOf
         LZT6YyR5mPodtif/+zwJBrXEktibFdWG6X/0VLYHvkrj142JcPZjKCtdvXMLnEZ3cAan
         yFE24caYHgAQ1C3YLtF7zWrftu8bkc0ndPDRmZmRZHdoFftzDyqYLfeeWEk7ca+pbDuY
         UAUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994040; x=1797598840;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TYUf37h6hFN3qXn4whyyhQqrB7qrpKu460SJBsg+/CE=;
        b=VjKMVozoMR+e05ze1V+wKO8z/pIt8KQ8tWF0dtRteoSLBuqCeFklgaMcWZ85hyj8EF
         S8arzg3dSgR7NcV9FtsFEyw0ZatBimR7nlNwmovzKJHY/L/h1sGzFJjvMgP0oUiNdY1x
         HfPsTgZoBRYtS4vJOJMNpN0xe5G/9mKy8mngaXj6IiMMK3SPzG+I0y/PL0O98mQKL3yW
         NR8cfenvjgduTL4iaZi7o5XhquY/0xjBoxRfKm4HfUzAaoFHWR/8sf4A7h77yhjgPFlB
         cS7zDJQjbeB+T6GLOIM6rtqF281/Kp2K1uaVphxI6gEuep7XcrkmUAQidFbHeLyxAufT
         QSew==
X-Forwarded-Encrypted: i=1; AL+hErHXeNWEY3xSmz1f62Qqx37H+qsXumYSxwMylZQXEgSnUmgY3XMUc/MELqGjluQly/dvGfg+SHxKXemJ@vger.kernel.org
X-Gm-Message-State: AB4q+uH9IUZ/b/lmfF1RyzVgBE4YZbpcPqIQ/9ZNIsajFRP1nKLV1Kq2
	MIfMmTpi1rlYyU99A6qVhOgfWJRJQOFUxAvj9t5INnRKKB32bvdHyoNUbHCIcQw1lFhz6cHNOYb
	dJMr7JCX81pVAYMTzPOZpFw2gxtpp7mvxklTGfyamrhZwsOOjGvD0ibANNcC1uQuA
X-Gm-Gg: AZFdTZcQveHFAgxbMiuybH4hXq52L0TRfq1CC6G36+BA2vA76izgjpjQ1nflU6cfjzi
	5KzazBornVWTs3WXs2+SrCoR1yKqeSMrYbgLqBxuPoE6+h1d2j6pcplLs+pVgOXAw0NBl4xazZi
	jZZpY/QBpecTGrGpOTWaCKj2+z+SF4dc2vrnxXX5odJ3LOwOYT9cG5KI8q/iBnf02gmEtRkW2Zz
	2ZlxCGvVcipT1aH8R1E0K2oWP5FWQaBbxCJCBLr51pBYEfjUN6ZiaSMOR/PP+y70q8VTy+LnoK2
	v/h6KSXdnIWl8Au/+fjpD95m5TkM3Fg+ml/z9La9XKBZ8U2+4ujA1smJQ6OItsr1DYhHVuP8bOY
	CYJTJ7y3cxeyfoJX3iabg+J9RZXPRxocJUBKVo7UbfidJLOMV0SUqfBZEkm8fMRyqmhZ347xUeh
	/SmUwGuG4BfOGkyTRMnQn/JSgjYn07YjRBsAatd2yW/d60OKZJKRK0xwI+
X-Received: by 2002:a17:90b:2887:b0:3b3:c44b:b779 with SMTP id 98e67ed59e1d1-3b8ba80f341mr2004640a91.46.1796994039935;
        Fri, 11 Dec 2026 05:00:39 -0800 (PST)
X-Received: by 2002:a17:90b:2887:b0:3b3:c44b:b779 with SMTP id 98e67ed59e1d1-3b8ba80f341mr2004524a91.46.1796994037785;
        Fri, 11 Dec 2026 05:00:37 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b3edsm3682715a91.7.2026.12.11.05.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:00:37 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v4] scsi: ufs: dt-bindings: Add compatible for Seca SA8787P UFS Host Controller
Date: Fri, 11 Dec 2026 18:29:06 +0530
Message-ID: <89ff7849fac80d644e36c8df4f3da3c5e79069f7.1796993526.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: hKZvx0SA7eYFL_8jKn9N3SODzHQMyoz5
X-Proofpoint-ORIG-GUID: hKZvx0SA7eYFL_8jKn9N3SODzHQMyoz5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX17P8ntgIj4jN
 sYVFcQEwZoED3dtwWSzzHUDA3qD7Nv1MTV6AvAGTvTIWliXw4x46J8nJA2Z9XSaPdILZgQK6XQm
 soI3Q/6GdN7H8/Zg5dwEne8s5znTOvJBj+hEd3dcbCd7YY3hp/zDsMn6xwoLbotetEcBp2sx+VN
 PpmQlRKY+YBnCmLHLSy04arL3t/yAOn9fn1TZ3PgV4mhiFrEasCNch4XYxYkNw/OZJEXP5QXf0C
 WTXQOA8M5ANPuj+oMqexY3vaeYfRVsGmzaOPHAaC9v+dLpg2tl1bBxs/ILODpiq+kPrSz8o/LIS
 FqSM73/CaI08W37K6V9bggNSyYf+ZKnDs+Y1KAnSqpTOvjnF/JQHRS94TcuSbrN1oQmiromts5U
 GI/QEKezJdMZRzt/HgiDziMT8sZaUf3x/Lh5excdJp0OmntX7Q4Wv6vuaLb461lPnrm9oXcjvit
 sGHoOk9w9NxlvtUen0Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX8dw32q4/AcZC
 lQ1HBU9n5z8XS4U06wQI2z922yTAcBUwA09yhwT/+FE+IvjGb8v5y3DW99nk3HaD82KMedm5/hJ
 aiqYzIwCfP5aXz9mLzCJkJlOK3D+dEY=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bf3f9 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=-HxXzDEun5oSb6KPOb8A:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

Document the UFS host controller on the Qualcomm Seca SA8787P SoC,
where it is managed by firmware over SCMI and is compatible with the
SA8255P controller.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC. The Seca SoC and board device
trees using this compatible are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

That series still uses the old qcom,secaau-ufshc name; Bartosz will
post its v3 with this compatible.

Changes in v4:
- Reword the commit message to match the I2C patch: describe the
  SA8787P model with firmware-managed resources, not Seca in general
  (Krzysztof)

Changes in v3:
- Use qcom,sa8787p-ufshc instead of qcom,secaau-ufshc: firmware-managed
  controllers use the SA8787P part number, as Nord does with SA8797P
  (Krzysztof, Bartosz)
- Reword the commit message and subject

Changes in v2:
- Fold the new compatible into an enum with the SA8797P entry
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)
- Rename to "SecaAU UFS Host Controller"; the Linux-managed
  qcom,seca-ufshc is documented separately by Bartosz:
  https://lore.kernel.org/r/20261127-seca-scsi-ufs-v1-1-4af7bb40c4aa@oss.qualcomm.com

v3: https://lore.kernel.org/r/d661a40b986e72a675a5315a7adec299833dca49.1796843892.git.yadu.mg@oss.qualcomm.com
v2: https://lore.kernel.org/r/2e02682435560e91d7e47ef5851054854e823249.1796217713.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/61136dcb5cde2c0cfe1b8f3a488e9edcf36043cf.1795517687.git.yadu.mg@oss.qualcomm.com
---
 Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml b/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
index 66d73e9025d6..d87b2b1f1540 100644
--- a/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
@@ -14,7 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-ufshc
       - items:
-          - const: qcom,sa8797p-ufshc
+          - enum:
+              - qcom,sa8787p-ufshc
+              - qcom,sa8797p-ufshc
           - const: qcom,sa8255p-ufshc
 
   reg:

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.43.0

