Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300579;
	b=xJktUBcwGwPQ0f9kXs6au3uk+yM0pQSBbar2JB0GsDGAq8fI5bRpzUWUQp22RBphFkEZ
	 Ia0n8eu87O1FnLUntKk/qTk1NpkDgV6fVqh6FRQTEhfQKzzB3xVXkrRubgHZBJJJtGbNF
	 B/i75u8GpObEm7SohXcNk/5hKy/qtafmn+0MPVkIxuPmqatETFmqjjS2qC+petkBpgWf/
	 ilMP2df5SCbkqVP8tR9uXvmPJ9wD58ZKr9pBAidrGuCCsEIKLJDj2mr9Q3Qal6vixl/L+
	 WhGQyvB0BOC4h7zcwGD0y/UXZRSa2cRuaT8BvlRmc48ABsPnbgKjeJJhNzE2A+2rEkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300579;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=byaBp7zhCq7aFaaQO+0pRr42QKT6tzKNOM1Q4ztF5Hs=;
	b=mvZbue0Uf6T938bBdPxP7PsJz+yz6Vj4apziOd06iEVk9PUT9TngYZw7tmAxdvZD7Kza
	 samIbWEV6A7Fyx9wWun/t+Z2BLtnWQ0wU+BXHIpdaLX1wxIXawida4eV0aUKA5zdxJOgT
	 7F/kz1jP6q1DUlxRr/29vNmex7G8QAwuMf3t+7gnvf0YNHJ51OgX1pQ9ymnJ5x/TAg6R4
	 Vei1AOVJdJNDaZg3LHmCFSokOetT7/rytVHSWPjggMqkuYIrcRJapWATMIgCvAXchFAaI
	 JqTnWjCmaeAxGLuw9ws74lkp8/OrIWCcuoxdGkvVND20NxNK8vHPTaHWm9py5ylRusQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="FpX/+Er/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SbQEmrpx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A54606A32F
	for <linux-scsi@vger.kernel.org>; Thu,  3 Dec 2026 12:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63A54606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FpX/+Er/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SbQEmrpx
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGGwd3707640
	for <linux-scsi@vger.kernel.org>; Thu, 3 Dec 2026 12:22:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	byaBp7zhCq7aFaaQO+0pRr42QKT6tzKNOM1Q4ztF5Hs=; b=FpX/+Er/wWIPi11A
	3KIYLfErUKZeuvIsULYkfaoL8Xuc3AlB2K7tq/68jbZEC4PMX/yB4ss6G7pPJGTk
	1178CtrPdEciPxVzPwAXApFnl0PfXQNqgoOt+/M2MBgCQXVYdkg9aVQYzM2hOWVC
	89uOjyMHH+gBwdNE3RXcMsUKLhCX7X6tluxtjIRIfRAfTGwqrLyCTKrKhMEj8QDW
	81XkBnVrV3dYEY0D1oMVEXIxvrXm93jZTB7x6PA9YTZoqYY6QZm7UWv585RKirbA
	D7tUh0P20J3QdYT2WF+Z2fPsAfFCyjR8n54jD29kjFPBhT4+SBe84gTv1ORp4xrf
	1SFAxw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5rsn9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 12:22:58 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41b099809so12233374a91.1
        for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 04:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300577; x=1796905377; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=byaBp7zhCq7aFaaQO+0pRr42QKT6tzKNOM1Q4ztF5Hs=;
        b=SbQEmrpxfMfS9AjBhJlttwCBPq0R7d4sMx++ZP9mrEqa8VLG6mUKB0/KxX7hxY1sis
         t7Iig2D0gcKAvoCQ9U7zY+PVueaiW5aFyF+fvpJ7E1Md35tTZ68cItgke7fZOs0nIQim
         D3ykeh/4kj4kgOYDgk3yY/BXfsjWmlVpUlea/n4O6J941TdZL3D5yY4Pd/hhNIYJk2Ij
         CrRwcJVsRI7T8FvfJRXvoxB5hO+pUnrW/kbWl5inS4XUd4SS2hG+ZtIcoKsa4hV9BVdW
         8iYxfHgNT7Z1zBAvQW9cIbH3yIKpMoNj/+Sa9Ll8ATQzjt7IOEeLnSxRJMtCU/hwKd2B
         N8wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300577; x=1796905377;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=byaBp7zhCq7aFaaQO+0pRr42QKT6tzKNOM1Q4ztF5Hs=;
        b=rxD/o62dbk5DN2oKUQY0SsMteGsrDeVU1yiDa2IOkIDPdsaE5opfJ0Hb3NbUbslJkW
         oKRTGDFyHh9C9nId+RHOP8+KXDsRZuVv0yOkjzKDjZD6AAnXYKt0ejWCTAEEu1wOOP1p
         TyL/uLCQnExIBw2w4vJjMFYsnWX8sBCZZQ8mNx/gZl9J6p353gKPkfsPIr9mpudu4CDU
         Irhndvt3ovsjZIa2tcnlcN99SIa8Wslx9wiVhsSwinMfBpRiu771Z0UarHMlF0H60cHA
         vfvC/dpuzZkod3K26/mzHKreUqHkVCVOPKHFFbRCvnlyuHHA4hN8/ektqDxBixB7tQBt
         mb4A==
X-Forwarded-Encrypted: i=1; AL+hErHrIZaQ2lqzeXncMZpQtYz+7u2Stc1bxR1HNnCYIXjKAnYzk7aepJflPxlWWhdSZQwQluK8A/XW6LbR@vger.kernel.org
X-Gm-Message-State: APuU4Z8gqDNiEHOy17hHVzX15yLXVDrgyRmSJCiJP2xhAGPU2DKvI/ij
	N/2NSKRAAkWEv9StVxPNDi3+meL1+txDupxyTJ/8uXVnBw4M65URWcyLs/R74JpdcRSw9bOi7O/
	KOpkTcDszuAiJuhHE5ezhIogLxXUuY60nMSbh/h3CQGqLU4RCOU7WHbT2Zm6qqIft
X-Gm-Gg: AZFdTZeTmR9c7eyb5NJuiW7Kje8Joi3GsOm14IiyGbjmOhtUtqyV5D4MQKG/Sl0ZKry
	2X7da3h9x0C5bKOmpjHaraqYU/lTg1YKTQPsvBsMNvT6/QFU5UyFGgEO6xwR+ooE+0qgPpSHw+d
	TFxl0YCo6oysHszV2PyATXHAJvVn0F7j1Zqc+XOIMlE8ZqmFOLpiBAduZUqzpG6MWtXtWuVKKxO
	gh3mXXmiOGyADNynO6D3S1fR1yLudG606QYQ/LCcg2eHhzfN9fiUYbWZY2l9PmjbslOKbonEJcR
	KY3lRyoKHijCC14zhWHYATPtVaV3uR53zXZd/7FMNBL2aube3SCd+KF0rGjum/0+gPhajJf2VHz
	QNoUNIpGUD7Cvt4CVGobpPaZx7wDyJucoUFa+3WSQsC7Cnyon3Y1FIRbS9hZv5eQYl31dlixiLj
	uB3SnKXg==
X-Received: by 2002:a17:90b:3148:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b41c8ffa9fmr46082637a91.17.1796300577196;
        Thu, 03 Dec 2026 04:22:57 -0800 (PST)
X-Received: by 2002:a17:90b:3148:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b41c8ffa9fmr46082592a91.17.1796300576574;
        Thu, 03 Dec 2026 04:22:56 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.22.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:22:56 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:52:23 +0530
Subject: [PATCH v3 2/6] soc: qcom: ice: Wait for HWKM BIST to complete
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-qcom_ice_pm_enable-v3-2-86f79ce468b5@oss.qualcomm.com>
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Gaurav Kashyap <quic_gaurkash@quicinc.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: Fji3OeQNdUdaCO_vmS228qOiHRVHSnie
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX8Z3QZaxnq4np
 3h1OW7OiCpxmlE0+F7yULGUiOplyVI6GnLuePVVv4khFzAT9yVQCd7Ba4acp3SF0BkiHluR6t0j
 Aq2xWMNv6biX5ZApDF9zw4+iIOOuhiON2FhAghj3Gqwpn/G7iV9qYiJ31KRdyY/FoZtgOpkrbhu
 42edJBOpMgaaUD5oMpuyFwmGOBkGaBtCyRjBVkjMnDM5TKODZqp5MTWNGd9Po05kjAJSK9gBUeJ
 fPFWkYhgH4NiRLmEAb1imHQfF9cYpDqjDLUPcKR2GkliKWEHf9DhbB5AgfmMNTOzuuYLADntnEr
 V03apAKL2M2c2rT+WNCHC7xBxLbXy00axqwjFI4fb3YEloInHQ3XkkRJ772oXKpg0KKYHRc1K5/
 3qCXCl6YBbDRD59gJo+dgJG5R7Mx/0CDmYaR59US3AxGbl9N92t2hpfkxNywR7gBzv49De97RXf
 XtF9s31oaF+HU1fWedA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX/4j7/GX/WtaV
 sTX20gooenXw17d/voP5tXaGsS4X1O/Yjgd12FcWiT0VwtdEl7o6lwP9DyCpiCWAk6WSPCeCDQj
 Vz21aYwV6W8DheSnyNenkZ+xqJtseaY=
X-Proofpoint-ORIG-GUID: Fji3OeQNdUdaCO_vmS228qOiHRVHSnie
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b115f22 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=JtEK2LMLIELB5vQj_oIA:9 a=+jEqtf1s3R9VXZ0wqowq2kgwd+I=:19
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030049

qcom_ice_wait_bist_status() waits for the ICE BIST to complete, but
checks the HWKM BIST status only once. The HWKM BIST may still be in
progress at that point, causing a spurious "HWKM self-test error"
message.

Use readl_poll_timeout() to wait for the expected HWKM completion status
before reporting a self-test error.

Fixes: 7cc6e0c34b21 ("scsi: soc: qcom: ice: Add HWKM support to the ICE driver")
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index 65114fd76f77..50211e428a0b 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -229,6 +229,7 @@ static void qcom_ice_optimization_enable(struct qcom_ice *ice)
  */
 static int qcom_ice_wait_bist_status(struct qcom_ice *ice)
 {
+	u32 hwkm_status;
 	u32 regval;
 	int err;
 
@@ -240,19 +241,24 @@ static int qcom_ice_wait_bist_status(struct qcom_ice *ice)
 		return err;
 	}
 
-	if (ice->use_hwkm &&
-	    qcom_ice_readl(ice, QCOM_ICE_REG_HWKM_TZ_KM_STATUS) !=
-	    (QCOM_ICE_HWKM_KT_CLEAR_DONE |
-	     QCOM_ICE_HWKM_BOOT_CMD_LIST0_DONE |
-	     QCOM_ICE_HWKM_BOOT_CMD_LIST1_DONE |
-	     QCOM_ICE_HWKM_CRYPTO_BIST_DONE(ice->hwkm_version) |
-	     QCOM_ICE_HWKM_BIST_DONE(ice->hwkm_version))) {
-		dev_err(ice->dev, "HWKM self-test error!\n");
+	if (!ice->use_hwkm)
+		return 0;
+
+	hwkm_status = QCOM_ICE_HWKM_KT_CLEAR_DONE |
+		      QCOM_ICE_HWKM_BOOT_CMD_LIST0_DONE |
+		      QCOM_ICE_HWKM_BOOT_CMD_LIST1_DONE |
+		      QCOM_ICE_HWKM_CRYPTO_BIST_DONE(ice->hwkm_version) |
+		      QCOM_ICE_HWKM_BIST_DONE(ice->hwkm_version);
+	err = readl_poll_timeout(ice->base + QCOM_ICE_REG_HWKM_TZ_KM_STATUS,
+				 regval, regval == hwkm_status, 50, 5000);
+	if (err) {
+		dev_err(ice->dev, "HWKM self-test error, status=0x%x\n", regval);
 		/*
 		 * Too late to revoke use_hwkm here, as it was already
 		 * propagated up the stack into the crypto capabilities.
 		 */
 	}
+
 	return 0;
 }
 

-- 
2.34.1

