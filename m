Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199316;
	b=d5xN3lPr1atDfXsFg6shX7kjQDAm0TOLph6jVCZGTwsQtw6hNfC/05WjalUDjcrH4pIs
	 tG8uRVS3zffrDeAsHbXwi7NNdn0mIAF4Il882EDh/icKT+9E+vOLt6O0R0bmv9lisl7Ua
	 i59ZpXc/f0j2u93E7iIGNWy2G3eSnw/IjyYx6rsSKe+hYO8nclJTHHcNusbMgElTh2lpZ
	 pD1R1NbN9gi7xDVReZ5YBaKufC0EGX9OJhrPXmhb8e/tf3l7P6rUtadWGxNOHyO+GrIkn
	 KGqU+QnQiJjG4oQaicviCaqYUaVeOvrC3T74hf4N4DY856M4OxhzPDbKbmnLfxJaRHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4en6pyfOAzHi67elwvVpn6BVepWMOyHtW5nt6sJXU5w=;
	b=dvPhGelKOkcqdTOkjUgLjbtXBAyUaVEZWSHEYJH3ODwG3W/4bi8HYzHDzu5J0VRoDn6W
	 v1wJ1qX1OdAZmtPPwCwd55TlFXhnFF7SHGravmJyKzZZpKTMVrseif01NYwe7RdRl6hFL
	 VvSlXYOElV0kW00uhfzoFC9h71oiBSknokH8C74gnqE9DOJW3a0AJapcWzhGYXFsFmnqO
	 R8BybIcaSF296Ur1nqNHnd92Nsa0uz+zxR8BBmkugif+ttEuh1Qb6MeNmkhz4zrNa/jlY
	 iReCc/QlOkXs0Q+aMMUg57bvL4pu1Yz7lgGx4nOm9cD3+sbafVaww1MSgC2wdauZr+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ItDIaLuP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FQJumUNS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBA4606A681
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 08:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFBA4606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ItDIaLuP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FQJumUNS
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p6xl2201543
	for <linux-scsi@vger.kernel.org>; Wed, 2 Dec 2026 08:15:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4en6pyfOAzHi67elwvVpn6BVepWMOyHtW5nt6sJXU5w=; b=ItDIaLuPv9It7Yna
	0dFjUdcAPje2HIaRBHx/DVS2JQyH1El2c4sNKYa2BbUgQuhMc0GJ6Br5vTIApl9e
	7g7LH9Ex1UQ1kpjmAlV9cw69yeayseHknKO8pv+BgC3aoZqN/pUgSsrsD9nh86wZ
	CPKnew8GEeWn++1p1wpxceKy0NNqImt87W7o5DVcw+x4A/vEcGakoAlxBIV4dqkQ
	ba1XcOBkb8IA85008JBwQU/NJCmCSrPfmhZdyeeeofXlasBpM8uoGsDC2mjj02KX
	P515Ph7MQOLwmsfb+IJKXFGeEghmEKmaADcyFrUUPobU0HLe0bAExzaMKYXgswfe
	kULHCg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3hsam-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 08:15:14 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5bbedcdafso5527542c88.1
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 00:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796199314; x=1796804114; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4en6pyfOAzHi67elwvVpn6BVepWMOyHtW5nt6sJXU5w=;
        b=FQJumUNSUvVRnNl0Lc1gph73V0yUfxj17esmDnMFS8Q4EIvNrRRavP6KcUeyJEamqH
         iv8ZCLNYjvs3VizJuXilvEoMEs9KlKqMRVzBF9XnlXq0Kc5ZpVWQcQxRWhzKzMoYxIP+
         nLHjOQCWEt3sRCr8QRzMs+UrdzW0BQ0c8/Nl80p7to5y5Bm2x886DZ+69vJrVumLeP+J
         SjhAbEukS2/em6VYmbSQ6GrOy/cnZOrjYMUne4oz8TZn3US/t2MZdc76hoNTpYT1O1Vg
         H2DUCbV01yuzGsKarKd7ij4Qa63bly9dZOc9bvMZ75RKoVbZ9ySjcUxYznfU4d0YIhi0
         sGTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199314; x=1796804114;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4en6pyfOAzHi67elwvVpn6BVepWMOyHtW5nt6sJXU5w=;
        b=OAcFoQkJNl54238MnDsbqSBgDIQNi1R6e73QSnP6Fr5zBye0TsPNmc736FVErrndFi
         KsERkdsh6hugpJjrQzTr+0fJCAeuDXPPPzKxyO7vif1y05xkthwyM3S1I+VuXeH01TbI
         BsEaDGjtMy6J57ao+R+OTPgv8pitxjQJb07oX2Xy4PuwXbg249E0YUDyYtqp5/npEC2E
         6y78bgn5WSr/IahtqlwUMCcNLS3PBKV2x81wwlxqZcvi+fC648ZL5aTHzvXftaF1U6WZ
         DGGXSQHoJxuS6ORju7tmhsIajXXT+2E34erW9b7JUpsJT2V3zkTMiISBS8XZha7rFSab
         JYiw==
X-Forwarded-Encrypted: i=1; AL+hErEPleMB44DFUcwMDlPjeBfxvdsyqCaIPMbVopxbpVQMiGl+pfHrxmMZDmyVByYYDGqOeYtTO27T+4CQ@vger.kernel.org
X-Gm-Message-State: APuU4Z+ey+Obe3LxPXpfL/gquQt3vlIOijskzVgLeg5Gd/rv4wBCAQiZ
	xGsh48L2bXVw1tRV/RsuGC7s4mV4RK3QdmSX+etcRBFci9RZN6+WX9J5gT8kr6gOhT1KtIovj8U
	txMKuu2OeX5sAR8cVZIUvdgy176WL7o1OhXtv41Pss1yXDEdvoLDAf/PZHObz5/FD
X-Gm-Gg: AZFdTZcFSN79G8fRueyI4ijrOxW2LEwHViNwqLaB20oWIuiZiDzoDQnenUE3W2lyIvH
	hSwrYhHPnDu5Xf817rO+LB6MLKPZMiINQ/qSFkgdioPWkkLZ9aptSHqixh6mS6B1B1OvUMYKqWR
	6T+VZgKIIMRzbqoNZ70Xn2sAAXYpvQGK3r14nM/9ZXA50x+xtsOA0mrx2kteR8s9eOBq9hu8eyA
	8n8YQdux40pf4Rs03ApLa1kyCi9qSaoGOMr1E5qrH1LvVhQt3ixa20sXs3fYzFFHIYh2WmmdQIx
	mw/C7O/F3dghawwDEEcHofuuDRZDoYFz1icjGugqb1gD+qws/r8Gy5adYQ4XUjzlMNopv5g7+bP
	OLvCICGuoZfXAcZXx56SVMORQslwTHoW/pSr6IsDvDyGLDbKzzs+iPipTxQOmk0uouD6o3Z5LUx
	t+2GbkH3lJUw==
X-Received: by 2002:a05:701a:cc83:10b0:1b5:6f83:3687 with SMTP id a92af1059eb24-1b56f83380dmr30635723c88.7.1796199313804;
        Wed, 02 Dec 2026 00:15:13 -0800 (PST)
X-Received: by 2002:a05:701a:cc83:10b0:1b5:6f83:3687 with SMTP id a92af1059eb24-1b56f83380dmr30635685c88.7.1796199313353;
        Wed, 02 Dec 2026 00:15:13 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm88145403c88.4.2026.12.02.00.15.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:15:12 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 13:44:58 +0530
Subject: [PATCH v2 1/3] scsi: ufs: ufs-qcom: Add specified gear support for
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
Message-Id: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-1-e2fe4cbce19d@oss.qualcomm.com>
References: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
In-Reply-To: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0fd392 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=TBRyIjXBjLUW-Ng_AUEA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: 5LIRohxkUPD9ICUYmVbvqlxM--C6abaj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX3a2LQHwM3gJV
 0AQ5IMLLdgJBcffxTA7kxotsEq+zXV6pzblkb1G3uxXnoDoLh+thHKae+gDnaC0CyW9otcYgXP8
 hNyHgtPQwt6ApJ6RQrqrO7ZJLy/Nrsc=
X-Proofpoint-ORIG-GUID: 5LIRohxkUPD9ICUYmVbvqlxM--C6abaj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX0sQ/yWINFHt8
 BlltRfB8mkYbCcVhdQAb6/5hSRfaUwKbYRvooZ4eipkZCpQI/YxtiuMGAz4j/aje0usxoyhk3C2
 mlwR/jHxl4Co/P+ahF8R0eRGv+KALL0eqUompPjacsmAYpPfGw+TFEeVEhDwS+2oPshEVKTToiF
 hofg89SdzqCzphEkiv08xpwCuF6mJYtySnAAh7BgFNB6Nt7arKFOYFkQua2imnV02pQHvXGirk6
 LLMRH2WiEZ+EuwnVsQNU5AxEbx7AWqeN18gDGuC6Avks2FveVjKdAipR73FuAaCIPSjMoKW2WSk
 6LU3NmytEDm5sYurqQRiTNMUppzLjzcmUb0+ADLg47UFOJuq/An8SqzRAdYbSkED22Xq1yN7xVT
 jd8n5Tu7wdVyOWgkw7EouXSPMYddLIYWqY3JVKiRcvoYLvW5e1yFWhYcQob1eGW19wFqN3Wqzzf
 TIYhlgZqQrNkyguXXUw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020032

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
 drivers/ufs/host/ufs-qcom.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 6afb8498b8c2..cc6380ebb145 100644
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
@@ -2535,12 +2535,32 @@ static unsigned long ufs_qcom_opp_freq_to_clk_freq(struct ufs_hba *hba,
 
 static u32 ufs_qcom_freq_to_gear_speed(struct ufs_hba *hba, unsigned long freq)
 {
-	u32 gear = UFS_HS_DONT_CHANGE;
 	unsigned long unipro_freq;
+	struct dev_pm_opp *opp;
+	u32 gear = UFS_HS_DONT_CHANGE;
 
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

