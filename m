Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441446;
	b=FClioXWgwvw7l9kzHCkfdYR0v/l08OJ+HxeMa/4jzQSRe7HelJUhQ4BzOblZG1/DdMou
	 5esj4OznCcCaiidRmXi1pZ1ae8gagXUiIJd8fvEwiWlAfk7xuZQba3Rcr2OhBZoMEsT3t
	 YMuYOqqMh9M6vsM4f52p16acRHCGjn0VBK5Sj3sxcuf2CSPCb5jH6HKK4Ow/Z2xCE/X9i
	 ZdE+F3CIyV+JtQZdu9ymZUzj3CoSSYKbDWFcgEmPbVbEPoOh6oVvFj69+2O34r5MtIC4u
	 MH6t2RduoFw76UuhXKDFQBEYx1Fc9Q7LpGLpm823zIwCbSG8U5ZqvObqVnGmySgZHqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4VA6pCpvghVrVEXQmJwjnOeHzRS2zKl0W+5I1GXYAK4=;
	b=0z1QW7PW1Bfbrj60nfXT3HHy35v9+vaP+0g9/vLJdBQa3zhCd0c/bap1lqtMSs82r2Gz
	 Fjn+AMeq2Hl9g0HVgo6xrlQS1O4dRDhkFMYTs/SoxiL0Z2FzqPVgL7zdD2ubfSYMCaR8i
	 vg7OQJhJhL0H3pPBoon+UYyQbme97hwDmyDur8AaEt76feWVDV1kQJ6nKyDZWc2N+eqxE
	 yGN9k7oVvx7Ps1iDEeqEDfWkJ9srYAvLlQz7MMZwIBJrMWclQEgfnHE05SeKDE/hF+i0S
	 gvKalk0kciIkkfSYsYVx6SRDExIT3eLe6Oqr96M6ke54g3xuYKPnREl5XYhITntA5Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SJtdgQGz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KYZY1OIq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FEE606A332
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1FEE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SJtdgQGz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KYZY1OIq
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFp7vZ660787
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:17:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4VA6pCpvghVrVEXQmJwjnOeHzRS2zKl0W+5I1GXYAK4=; b=SJtdgQGz79Gg4uKD
	wgi0X3IgnvRG+N568IeXiZpieiDSc3+fGyUBH4txOAZ/L6cr68Ke9tE9dsFXAOfn
	CyC8Qo0aaSwugztYYxAzgNHuMoUoJb8JvdV0mPtvF3cQ+uqfVX3jZ8giIVvDUiWt
	JtXAIVk4Cr2pdFo3C6wWMEPCIvOlx8Mm6d4sMYvLPVoQHmNPLSb+gFWz1URFilmG
	fGzi8F38P8IJG6mk1GCByLcozD0Dy5Hg7R7iflWzDWsmUSqI8CFycVhBTAQkb/fL
	cjxlQQTmUQXF/1uSkrv9g++C/GKwG7fNiv7O93/CaMNr09DK8TOCtLoecVe2NIlC
	dARROg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs3uj5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:17:24 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b95ced7c93so368422a91.3
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 09:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441444; x=1798046244; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4VA6pCpvghVrVEXQmJwjnOeHzRS2zKl0W+5I1GXYAK4=;
        b=KYZY1OIqjs66njPHXaxNMLF9CJOfTd51IavtyU0fz5PSJD4cnpSKtLjdVB4P4G7CxV
         5wpT+GQKtdBS2nQnTSAy/iFgqlmwFu5EOiGcih795/pq7nRj+sq68oH9CW1SINdku81y
         htT5SzAxArnNO8G7An7y5Idqxu1uS/L0BYzD7bj/Reje/KGuWoTzQ6PcogEM7KR9pNwr
         xGno72Gc3AM1GLXZ6cfWF1qdzMWj47p9yRikzT3M33zkK29IcBGtDuLHqJ9eKbd6cK53
         7vf5lADLhulseRnaH1nJx5t+4aMrbpwMEy4RBAfU2TAj8wAWUCTTUbIh7gyzEa/Q1s5B
         dRHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441444; x=1798046244;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4VA6pCpvghVrVEXQmJwjnOeHzRS2zKl0W+5I1GXYAK4=;
        b=UJHn9X5sPKOzYR6gvtIX7r6Zcj1Bq2MkHm32KaxuZMA9HWZiXe2jsvIgSfsGSbPgKK
         9e48ounBwalbqC7ZKX7MiXFBKS/4CRYYFAemmMEXxLia2ZqK8srcseDstEtoxhcCmoZm
         dBR4qLK4kfGphYu7QQpA2GzHv2ZBPwYwdkT7GR74jv/zNeVmbwm8xlHBb1Hjyjo5I0yR
         Nlwz2VDDEXQkjlBjVqQuGWZJ0lkRd3VhhifTYBkTR53C1GHE5BLl+63o/x5qUvbGGy93
         RswNZoApqGRGynUkjiOKAgujpRFuNtElLMZRsWFJRCqfLV5eAhcO9YeGwvSeW8XcbK5y
         J6gw==
X-Forwarded-Encrypted: i=1; AL+hErGf0bSj2hBgsy4eIujEWyLKRtqBmPpONFia5vRqI9KMEkIwQZXWHveZ7zKrvSuat9eA1tyHqvhEQ16k@vger.kernel.org
X-Gm-Message-State: AB4q+uFwQXSZUGXoGpFwSIHEVqV28j7XPq2UUaBog34dJ1UbDfaoqDSI
	g2NKwlEbaJ9tMBVvuRir197+NHrINAEt0OLlkx8cyZHeDFxQkovVPD5rqMRyTEctuoD4SnLJYc1
	m0xxZ4cSDcy+rJAzitJszdw7wtwQxhKzsXFwhT/CWTdEnnsJ6zyRD9IAvGMBO1uSC
X-Gm-Gg: AZFdTZckS08JMrFPp/kBQjgzVAc/Ub5F5m1mqF/cuC98DCxFVmuxCT1c04ZSZvvPqLM
	cJJzXfeP5LrenUSV7PXyq9N9xDYa+h+UNfPSonQa3COfX3YscyiAsoecB9kc/dOIAHTw0t9FU6n
	aL3W3lcMZjM6MksGdYTFM4K9JY/qFTAlM7jXME1VgslU+AQDTmvL2lWuQowM2KfvfxZM1JM2bMO
	VE4xTg/Yd4YEG5wjxFmSDVTZMuVg+tLVz/E5m+K/QKR6leT8A1ZtxpA6WaD8u/3MLd1tzMdisJM
	Q4p/lChu5zqQStM2P76HLsoly4tlDhPLSMDgJuamBhYekAeJ4nZF+eNVRjoSTdoRHuaCAke2PoD
	SiTAWqRwS6O7MAHduPFh7ZQStRBSqKi/KTOZNiNb95ZZ09AP/Cn8/Kzgx8ZQcvazaPx0gL+CL0P
	AGVqY2gvPZ9CwNWYG4cQ==
X-Received: by 2002:a17:90b:4b81:b0:3b5:cef6:12b5 with SMTP id 98e67ed59e1d1-3b94ca9c7b4mr2725028a91.66.1797441443710;
        Wed, 16 Dec 2026 09:17:23 -0800 (PST)
X-Received: by 2002:a17:90b:4b81:b0:3b5:cef6:12b5 with SMTP id 98e67ed59e1d1-3b94ca9c7b4mr2724577a91.66.1797441432818;
        Wed, 16 Dec 2026 09:17:12 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:17:12 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:13 +0530
Subject: [PATCH v4 5/7] scsi: ufs: qcom: Unwind resources when ICE resume
 fails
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-5-2c5ffbbcb1a0@oss.qualcomm.com>
References: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
In-Reply-To: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Satya Tangirala <satyat@google.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Avri Altman <avri.altman@sandisk.com>,
        Anjana Hari <anjana.hari@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22c7a4 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=W8bsb4p8sh9gl6uokuYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: viFhuRsn01zGPW2UkdTVGBkEK_beRn2w
X-Proofpoint-GUID: viFhuRsn01zGPW2UkdTVGBkEK_beRn2w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX6WtWe95U+Ksn
 1n0l55Zp/avyGv2GR14DrddLoFAd4bmDHG+cWZj4hBuxiKhNBp9mzc2mHRtiLazc5Lb3DT2xxqD
 8uvscx59Hx3ogeQEOsUdL4jyfP8D7kI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX1U5IQfea6asg
 9SyIAZknRo9FlhF1FSRkPHtc29x1VjCLUNgJlDgk1GDQ22bI+cYzg+j8/o9ayG/xP9YIoRFkM0F
 qstuO5S88jYE3ZdYAr3p5rQ3oh1wJVWfZZtuVToAgMMxcVdFYh9Wf3qwuPLF85oEgqcPOi9pBT6
 Xr7eSB4j4gkROa32bNQ6V6wrYroZec1aPzeu2V6Dlq8CuPl5BPgjoZxfsoOe/WkVOWP2WhLBY6J
 lFaTpJP9QNr+OY9E8F+IsqeRHOD7nfYKgn7JUP18OuwlbjejK9tXQLsPWxgsi9atVu96Xd06UYM
 c0hWNjbnkTrlEIZgtf4sU2ejBZwkRzsWNt47bDCtEWJuSLvEHvy0yLylXfw+3eWat4cvi382Cow
 eofxVI+PpS7s/nIs5vn/AI1MkOo+o0y0cRY3bczUtrjwQCJ4djoNnZ69uPS1233wre4mjmtOVPK
 Bm+wQRiHTGQBj04BqiQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

ufs-qcom resume path enables lane clocks before resuming ICE, while the
firmware-managed path acquires a runtime PM reference. Both return an
ICE resume error without releasing the resource acquired beforehand.

Make necessary changes like disabling lane clocks and releasing runtime
PM reference on a firmware-managed failure.

Fixes: df4ec2fa7a4d ("scsi: ufs-qcom: Add Inline Crypto Engine support")
Fixes: ad44cf1b2845 ("scsi: ufs: ufs-qcom: Add support for firmware-managed resource abstraction")
Cc: stable@vger.kernel.org
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/ufs/host/ufs-qcom.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 6afb8498b8c2..67de6c06f135 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -859,7 +859,11 @@ static int ufs_qcom_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 		ufshcd_readl(hba, UFS_MEM_ICE_CFG);
 	}
 
-	return ufs_qcom_ice_resume(host);
+	err = ufs_qcom_ice_resume(host);
+	if (err)
+		ufs_qcom_disable_lane_clks(host);
+
+	return err;
 }
 
 static int ufs_qcom_fw_managed_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op,
@@ -886,7 +890,11 @@ static int ufs_qcom_fw_managed_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 		return err;
 	}
 
-	return ufs_qcom_ice_resume(host);
+	err = ufs_qcom_ice_resume(host);
+	if (err)
+		pm_runtime_put_sync(hba->dev);
+
+	return err;
 }
 
 static void ufs_qcom_dev_ref_clk_ctrl(struct ufs_qcom_host *host, bool enable)

-- 
2.34.1

