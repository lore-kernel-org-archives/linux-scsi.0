Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799849;
	b=MsEaTleEEiKE10EzwUV5bMGXvttSteSSqkgT+wCd3M4mE+lRGxTIS+OhZQ3EFy5EK+XD
	 3rfISdkJ+iFb/RB+n5Fzg30dlvwSr5iJETdtLjlrywa1I88QVvwBOcrk01wWQn2/jGd4Y
	 TF3pNe5CtKapTsavYCturmI6fXLl0GhQtINMAKL8GWowcSTLhCb+oSI3RPL3yPXoQY3e9
	 w4N0XfOc0caA2hzN2P9vEQh1u1dsxg7F5tGaG5zcExG46oXLDtwztXnwyYBhZrczPQ4rB
	 XS4mXWpUVnzX81iMf3I8xVrMtXODsJaX8lI7istbwLQbJ3zgtZpXafyQV8GpZQXFvhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ez+ejKoa98McFBh0fNPKVQL1lf2+DBkMHU3DlQ6f5PA=;
	b=YxLfd89m/jgaIAc/H3XlMTiOa/edA0soLwErAK0+Euu51X7HXhg+VDxzkhO7NeDvetnp
	 dsuKTfSKKzMBXrd9OYto4ytFAcbi6GFU2cxQX+KEdB5gTTxJuF9M1Pax/HijA2fcWfd1b
	 QXUVq7Ocb4Hr6sht0UKSTZs88ZMHec/CfD8PFJFrrQt5Zh+LFn+Co0ZAsp16zqECOgeRU
	 GIApD5trXZMn57iBNhxU1l/FFecl16whrTAGLtTV5Agnh+rgSuujfzudcnp8wEFoiaf1a
	 0/GFFWAzubiivYv3wpAtRY2G/6aOyBvesn/4skmCdR1mwu2mwtgEKsYXqZ7cVJifwjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BPk4fYAz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MPrHVI6U;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA72606A32D
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 07:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FA72606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BPk4fYAz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MPrHVI6U
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94E6P7495141
	for <linux-scsi@vger.kernel.org>; Wed, 9 Dec 2026 07:04:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ez+ejKoa98McFBh0fNPKVQL1lf2+DBkMHU3DlQ6f5PA=; b=BPk4fYAzbKeM6wFy
	c4p1OX/O+SF7UyT1OE5VYAmzULdpfhV+tLYThnEPH/toFNpyru3xr4iILbqnrAPV
	3/3hv57oF9A/lBr+6cs+K6mOo4zU50bjwEES7UjMYbNezPTICIeFeLy5SLhMxWJ/
	FnKkMyLD1WphTFM/NKcibK0JzLBX8TR7W9DA2HxcbLOKm9x9LAqfGIjxvz6Y9m6H
	3M87fALn4zW2HMwzF+zX0JHo2kXYKZV46ZZ6zHAiqex831i4KLjRTkg4eYn/L99X
	tgaur2RxanRCMzOS7YefO8fbT8VLS1t4LbvfHxqCWF589wj4HcjHY7anjAgEvl4q
	vSXrMA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j3x0k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 09 Dec 2026 07:04:07 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3425098ae4bso1893891eec.0
        for <linux-scsi@vger.kernel.org>; Tue, 08 Dec 2026 23:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799847; x=1797404647; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ez+ejKoa98McFBh0fNPKVQL1lf2+DBkMHU3DlQ6f5PA=;
        b=MPrHVI6UDUAjtuBtqYatWVAFIzyUrm1pQ32SnjxGtH46DehxuCsYd0EzE5vAHiFZ6G
         TCqjmoa6aG4r7bitnXAdxcv3pvLbk7TQsqnBsWF9Pe5l8bmmFq8eXrnvFg8+1E/5YUkt
         4QcYI2LZ9vhc/Gi05SD5P9SPDGI3T8VWnAT2MmEI4sJujLtuv88bdNJ9og9Gb1dCziTm
         R6XzhwqHfzNrKP+dmF+Upm1amC5Qqw9JlqiaEVXwWySphQFgKDL+mY8mRdiuk8cqUiM8
         wvFJsTHUpMsufZCfCMeEW9Ef/1M9lm8Z9q4KnKv2ZD0H8kAitJi0ljx1X6w2yoFkDoeb
         Bzng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799847; x=1797404647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ez+ejKoa98McFBh0fNPKVQL1lf2+DBkMHU3DlQ6f5PA=;
        b=HQamugAphEKSRScGtyiZOHxgbZBvyWyJ4vy3faTWU1L6TO/uFUEEkdSrJdPGSZ+4cc
         tViME7OhhesF+roZazBg6S3RHYzktQzdWTki2Q50ggx6SylTXRDhkULTXcXDXssZ1b/t
         zQJCwW3NSUJHFW/3giZl7BbDvk/8XZcgvPGWSyTAvTd6P9PM8BJ9tlbkfm/n0E7jM2Zf
         31zk86yW4ORmSFqOGQK9SFuJUxlS88GJNQj6+AyoJADEnmpz83w9qpJ/sDZE83Gtl3zf
         9xxS/nDyvEZSfSuUaUDNtvyY9oupM4AbBuwwBcDSGUO2eFDxuzLY5FWyPi0T3K4E/BYf
         HtbQ==
X-Forwarded-Encrypted: i=1; AL+hErFLYLJhgTJVlAVfZn8wUUx9SrXzx+/wtTF+SA8aGdJ3oGgn7PmVRGn56x/koD/tTtTArlzpLVhUF1EG@vger.kernel.org
X-Gm-Message-State: APuU4Z+GDMTkLTeCf+/bQD1WnZ3bXM0mcOM9IPE7mdbvIehYnRTgU6uU
	Zinx0MupNy5VtoXaO/Ou647j8ctIiSTW6nz01MkiNKxTr90LPWTPW8DdVrUkdA5o+8391Xnjlmn
	pMGPUfEovaWEYz5Z8xbN37qTEX4U+9dMXneB/QmSEUZexVRlt9CCX/DBR1kWBgVvg
X-Gm-Gg: AZFdTZcJHE7VH4lb9pNDj86gCf/pYx1QFHftVSaxp0M7umIhKZrSDRHcYA52QnDvmu2
	bdbfb6q2XqpRnevVXvslTZDcMNUTo2DViAsrq1nT/2jiz5sO2NDQkD9PppT+xlrvkvHynDaw+Tz
	TvO1ZrmvxLhXmxnAgCqx7owzuoZcEyvnJW1GlqpZzSyunPj9h1eUfx/nI4ftCrFUvceBMFTr5Sd
	myz2SCFTin+zFfL4sjXL73ZKXrFrVQaaGulq/8IDpych9X7EScnQFqNbrjxCjfPyVqAbZarsHaP
	XgS7AGH0K7KdP+c/y17EXNtELt5eTn/Ci4fYNarVJT6SVt/a6fexHy8Zq6xSpQBIzaO4AjPffog
	ykwnneA8nhCWNppz80A8CIkfMfb09+Deu4Pn9tzLby/t2QlWNrUMtFNQ3/xLAY9SJBsZ7Rw66an
	RWkoZ3EXhTSg==
X-Received: by 2002:a05:7023:a56:20b0:13c:f65c:d5b5 with SMTP id a92af1059eb24-1b5f37e1f04mr3924915c88.3.1796799847165;
        Tue, 08 Dec 2026 23:04:07 -0800 (PST)
X-Received: by 2002:a05:7023:a56:20b0:13c:f65c:d5b5 with SMTP id a92af1059eb24-1b5f37e1f04mr3924889c88.3.1796799846715;
        Tue, 08 Dec 2026 23:04:06 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm4812425c88.1.2026.12.08.23.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:04:06 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 12:33:43 +0530
Subject: [PATCH v3 1/3] scsi: ufs: ufs-qcom: Add specified gear support for
 multi gear scaling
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
Message-Id: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-1-8811e1b91326@oss.qualcomm.com>
References: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com>
In-Reply-To: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>,
        Ziqi Chen <ziqi.chen@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: yV6ILD4xJzTjnvWJTsy_cJ2MQ-n9uMK4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfXw1dCcvFC8jxU
 Q5SVlHwgfovzk1BvwrGP8+rT9q+U9ERmHtWqsfHO9kIrURQnbE7n9MlgU/SKQS5/4bsOJaTQtSr
 t9hn/cE1685AYXBzN3+hh3MrMsJ74s6r+79kabqzQWN4KECksT+veBakVv34mVC91NZHIPe7s2q
 KTGE06fwTTmE5cx054voDhnFm8VnUUtB3oBu9Lc1OQbvk5r1Ykiiu3XIF87/D+lLP74eMNbsntU
 yqlgRy0kODM7sPZ27KRiv5voge2R6+iFr/98dIWP00D9kmLtlA+VOQCitjXEZTrbRIPeMwgcW/Z
 WSL/uq0NSg2n3JvJojhPdLGd+QR+eqNeIsiBH/NhPwcH73vMNqMW+pVPCDOLOYySCtaF5AhvacU
 kiKC8BgN4dHU+bKe72MCxJhp+UeJtI9qgrISoDt1g4Jpwt++XJ8rLgzVA6lwhS60iWaNhKzqzUR
 4tbEsXWWbJEiIapOHWw==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b18fd67 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=YzorNPvUMMs_jl1oJJoA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: yV6ILD4xJzTjnvWJTsy_cJ2MQ-n9uMK4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX8GpJOBZTBRYj
 Fo8uK6qcXnoSh8/vV1qFc+1QRBtVzWxmxeRv78qUBhexWYRwDinXGkzknEgJ90hkRpckqtt2v7T
 4w3PTwRxEzncrySwtAsgE9E8tB1VIBc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090024

From: Ziqi Chen <ziqi.chen@oss.qualcomm.com>

The UFS clock frequency and gear speed do not necessarily have a strict
one-to-one correspondence on all platforms. Introduce a device tree
based configuration interface that allows specifying the HS gear
speed for each supported operating frequency via the "opp-level"
property in the OPP table. When this property is not configured, the
driver falls back to the default frequency-to-gear mapping table.

Signed-off-by: Ziqi Chen <ziqi.chen@oss.qualcomm.com>
Signed-off-by: Nitin Rawat <nitin.rawat@oss.qualcomm.com>
Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
 drivers/ufs/host/ufs-qcom.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 6afb8498b8c2..472cc4e63932 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -2506,7 +2506,7 @@ static unsigned long ufs_qcom_opp_freq_to_clk_freq(struct ufs_hba *hba,
 	bool found = false;
 
 	opp = dev_pm_opp_find_freq_exact_indexed(hba->dev, freq, 0, true);
-	if (IS_ERR(opp)) {
+	if (IS_ERR_OR_NULL(opp)) {
 		dev_err(hba->dev, "Failed to find OPP for exact frequency %lu\n", freq);
 		return 0;
 	}
@@ -2537,10 +2537,30 @@ static u32 ufs_qcom_freq_to_gear_speed(struct ufs_hba *hba, unsigned long freq)
 {
 	u32 gear = UFS_HS_DONT_CHANGE;
 	unsigned long unipro_freq;
+	struct dev_pm_opp *opp;
 
 	if (!hba->use_pm_opp)
 		return gear;
 
+	opp = dev_pm_opp_find_freq_exact_indexed(hba->dev, freq, 0, true);
+	if (IS_ERR_OR_NULL(opp)) {
+		dev_err(hba->dev, "Failed to find OPP for exact frequency %lu\n", freq);
+		return gear;
+	}
+
+	/* Get HS gear speed from 'opp-level' */
+	gear = dev_pm_opp_get_level(opp);
+	dev_pm_opp_put(opp);
+
+	/*
+	 * If opp-level is not configured in DT or the specified gear exceeds
+	 * the max supported gear, fall back to the frequency-to-gear table.
+	 */
+	if (gear != OPP_LEVEL_UNSET && gear <= hba->max_pwr_info.info.gear_rx)
+		return gear;
+
+	gear = UFS_HS_DONT_CHANGE;
+
 	unipro_freq = ufs_qcom_opp_freq_to_clk_freq(hba, freq, "core_clk_unipro");
 	switch (unipro_freq) {
 	case 403000000:

-- 
2.43.0

