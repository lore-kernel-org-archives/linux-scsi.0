Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300585;
	b=Kh4S4NaAQ5M7IMHEV6FJ4Ps3JM/AsSNY2oZIZHIB30RvpJSsBlqkpaYMP0OITSCRZh2B
	 W6NfejtrAGMnCDkNShwOpYgXHi/KyZIONsy5Ke1cWoAU0X6uG0TEZsgmCpmZp523acR5+
	 2uz3Bxf928Cap5V4IS5LVpxknm1vjjTtL49nm/m2/7UgfEf3GlslDEkDgWwwKq4cPX+tZ
	 pqyEBs1p1e9PoZP5wZIdovNFCt6JQL5CpD3YbyPtFHiLvnuQsZmWm0iF3xERLPn5XXI0m
	 93Uz5zd/KVDOqet7jXzUYxzygkiBgr4GyTExSFM9dtEKPMRcgZ/KQbLQC3YUErDjbLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300585;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=clzBb0y6+O2uuMXyXE9G9wWxYrDnT1Y41tB/iYQhipo=;
	b=VJlDpgZ4s84RNj/SPVtZKVJgett/IosJwTXTZPfbf0UnKIuxOT0ug5M94PmG7T2PV/4/
	 8UL9Q01ePfq39uK94xFaicU0X9W20eD3YGHfMPsZ2XR9wF8aeMu707m7eAo6ldeLGVEYN
	 DYSRIPV4dycoqVMSdbQuBXrZYses0rkXtleEdHITcJ04LdeXkoPqhgKLoWRTdObewXWnS
	 0ExHTLvzuga3pqB0hKi2MKcKm+pbcxxtEWjFDIAyOSVkPbzQGQ/t+ikq26gjVXYTh8z6v
	 qq+CMrwCKY3QBJJkHQubsK9ETl+Xj8Z3FFYgd5kxuEEGn0IHUqn+pQKEdCNPSGOVvrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Utd9j4wb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WbwMr3ss;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27494606A33A
	for <linux-scsi@vger.kernel.org>; Thu,  3 Dec 2026 12:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27494606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Utd9j4wb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WbwMr3ss
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3BrGGg3390720
	for <linux-scsi@vger.kernel.org>; Thu, 3 Dec 2026 12:23:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	clzBb0y6+O2uuMXyXE9G9wWxYrDnT1Y41tB/iYQhipo=; b=Utd9j4wb1fgX3iZu
	LlfXbRbveH3aPx8C2ED1xb360TykZ9aHXngUOhM2efs+Ah6c3voyApTz5V22CodI
	eqputHW2LwxMRROFnz0bPAq4haXnLwbQPDlS6FAEoyISKdSHP5Lbz9ZxgXSJpo9s
	K6agTZvoVElQuzcDYceDBEpLV6ziOQBa1L/m4BC5dnMP+rRFkQPGjhCvjhJAdM1E
	dEn/P0QeitesjuO5+z0b/tQNT3DvcSkn3jRny7HF1PyohR/GHIwJwqY65Kj4ZQVx
	uQ8vxxu60T3AagSK3nX8Eiyz9UF1z2tu2M0VG1F/v+YbIGefOgiiNyRcUq5+xu45
	xLcmag==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb7xq03gn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 12:23:04 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso12312849a91.2
        for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 04:23:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300583; x=1796905383; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=clzBb0y6+O2uuMXyXE9G9wWxYrDnT1Y41tB/iYQhipo=;
        b=WbwMr3sss9+fGuT/f1SemSQYIDfeCEzIlSlIkgzsgkGE7K6xQwwUJQkGvnwY7jgY4q
         L0+2LchpdMkNyrd2dQlHfw6CmTdR/S54cudR84TN3ylLBpAC36OftvaVM5GUpGDZRUKD
         ipmnhZdwa1Ln3TtwnrquWX5EsUtxRlWkmFzYJKDM16p8kCuzKgM55VWVpLobfJkzOmEF
         lCdLla6h2n/xHZL+2sgIBsodlZZF4QFj/ER8ldE5XIqiHSffbCFIljcFwxbunsp2ZKas
         4AJCDV+ts1EDXj8uDag96uTG1jWJM1+HJX44KAHB/aAIpvk48P4gc9c9XaK2O+8Hi3lW
         gk6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300583; x=1796905383;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=clzBb0y6+O2uuMXyXE9G9wWxYrDnT1Y41tB/iYQhipo=;
        b=npOY202k+IY31HByCJQ1fdZ9Xbg689biNo+UezOwNfYvJMS25Znjbx2JmvoUMhKeVZ
         1q4VlP54ApAUZc86MH8icPiVk58WMHJid7iIQ6yTguiy9WKPvLY3RH5uTpWi/xozm8xe
         FmtbBgP2fF8zBH3FAggcFSxlZ1sgDy0TxeirbKHPQIluwzObZDMnMa8y82Xrf5MTAnaP
         i+pzJMlvRKsnIROJVpoF+ZvkWifxloWmeBVzef0RyqEyjBabpkLiNAoCsJuVXmG7oBnw
         x2GR80cWqW+9GxRtbGE18O4lJa4kLCPFPR0d2LADD2Yz0ID2BrM5oIRCRuZbVQfJfP1L
         GVaA==
X-Forwarded-Encrypted: i=1; AL+hErFQItMBS64DqTZNZxSz28n8zNnz5FZOj08nsMblbkbZSEwb7S8eC6euTlIfAb/Zog331BmYk+W8x1iW@vger.kernel.org
X-Gm-Message-State: APuU4Z+sv9hdCSBSMkBwIZz1IoQS2zcY084+UfxkEms2ORvBBwQpGWmZ
	0I2G6MOJQTRUr9CmC/Wcn2C1iqjVcCe5w+mHkjcYj+/vZxnCLObdyXBiUmQyOTXHxMJJEBUukAr
	KjTw0g+UQSHGplh9m1AziaZ3SelEMH8sWSHq9y2Ad7pMoAP7Fx1jkzQUruwT19KMj
X-Gm-Gg: AZFdTZez3bO4x1yYTodWaaTvR7eF+hFXat5uRyUfgl+gCXCDKamagLYh0tEkxXpVkR1
	3e24ZoxgRLqb6R1fhP4J43W/Zis8yC5J+BC7fQ4T46NWW1YY35P0Jh0h7NYUf3vMZhQpx4Bz5L4
	nZfxIpjTaGpNSHCciZ+K+QxldKnKWmd2F/73RbWXkqB+tSfDEvJhQavjDpSeoeAzZYqiXlA2tMO
	tFkW76/VPNaZIt59ThxIslblyuDxYDyAFcD/QAjYGlA/EtNiaE0skdbj50JF8Uex2kVcXy6P2nt
	+K+FBFMEUKHg9CffNUoY9pVcPrKfwo/VPkK7TQoJrqtI4fRHvgOY0XFc49dcwKc89QWBr8YNaEC
	4aZhG3m+ODc7J7yOjPPyJ0QH3paYeZhi/2FmN67lwaVSYtd/LV2DATf9UDnzLj2OLfCxMYhsrQD
	aiBscpmA==
X-Received: by 2002:a17:90b:554e:b0:3ad:6090:a189 with SMTP id 98e67ed59e1d1-3b41c95be86mr44880235a91.45.1796300583121;
        Thu, 03 Dec 2026 04:23:03 -0800 (PST)
X-Received: by 2002:a17:90b:554e:b0:3ad:6090:a189 with SMTP id 98e67ed59e1d1-3b41c95be86mr44880192a91.45.1796300582623;
        Thu, 03 Dec 2026 04:23:02 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:23:02 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:52:24 +0530
Subject: [PATCH v3 3/6] soc: qcom: ice: Fix error path on resume failures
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
Message-Id: <20261203-qcom_ice_pm_enable-v3-3-86f79ce468b5@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX8aHCj4tYmA4J
 Lw1NFbMYbqNPnckujz73v2FUjkMweMmp8OUBWTgr3FGVry9Vxk2gbr059spR3uZ039VL3Zo2BcO
 XNUXx35RGJ3P+edxjN0ong0A8/fYq8Y=
X-Proofpoint-ORIG-GUID: PphvAcdXJEYX7ekPjKN_tyAXoCL3rE9X
X-Proofpoint-GUID: PphvAcdXJEYX7ekPjKN_tyAXoCL3rE9X
X-Authority-Analysis: v=2.4 cv=cMh1IVeN c=1 sm=1 tr=0 ts=6b115f28 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=XPUVvQuQpbHyghfjq9QA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX33Xyp/VDtinZ
 kc+vUvkjPEUx7Fzqg58ImNp0/0wAw6uGz1NxnQ/PcQ63sf90NOctoFQRNEyQqffXX7t8FaVIq24
 v2sSARm9pyMc1IIHTaypDTd2uhzER6ZVnCj4LfOgLANS0Zj+LpVD8h0d9TCZx4DXygCoeWzbYte
 1hkunicgm5+ZILfECjZ12SicrhuSof9h+K7eXVrg+Awx4LP77FZXY0GsqnhgfVw81uxabO72O4l
 QvRKjDWfoyjzgd78z+vYE/vLw5mHBFQny4hkuXsajBgf88E1H2ay1Y0XImKEqSFX1lzD2Iciwdj
 cwJ8J2t/BZJF8Q4aN4ANFb6JgGdK48RBntBkwg2srpcGrmaFSgCBc9yzE5cHuxAxj54eQTjSUml
 JCWjR2lzPgRH9ELn+YR7IMjExjVoTNGqFLdfVhOtRPZUGkDJqWeO7w25Brr0jVaoRzY1J9V/Ckv
 7lKnzhvqX/bdvcg14QA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030049

The ICE clocks are enabled before initializing HWKM and waiting for the
BIST status during ICE resume. If waiting for the BIST status fails, the
error is propagated directly while leaving the clocks on and
hwkm_init_complete flag enabled.

As a fix, disable ICE clocks and clear hwkm_init_complete before
returning error to the consumer.

Fixes: 2afbf43a4aec ("soc: qcom: Make the Qualcomm UFS/SDCC ICE a dedicated driver")
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index 50211e428a0b..beeaa6708206 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -334,7 +334,15 @@ int qcom_ice_resume(struct qcom_ice *ice)
 		return err;
 	}
 	qcom_ice_hwkm_init(ice);
-	return qcom_ice_wait_bist_status(ice);
+
+	err = qcom_ice_wait_bist_status(ice);
+	if (err) {
+		ice->hwkm_init_complete = false;
+		qcom_ice_disable_clocks(ice);
+		return err;
+	}
+
+	return 0;
 }
 EXPORT_SYMBOL_GPL(qcom_ice_resume);
 

-- 
2.34.1

