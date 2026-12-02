Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208411;
	b=VsCsrhc0lDa2lcZBJ7wlzSTtP2dS3RImvnyzIA9dhOcAPXetezNsuKafQ16WHud3KE2z
	 lEDiV6Jc3e7OAeGVsIEg0paoES0HwyBubsGFTeScqBy7z/2bUy2iiYPwnTiEKgyPSsrCi
	 gj221y3c5yL//1npGmz0AiHNIQsmQZUTDI5VdYRYzYeF5A6i8+Ows9NAKtNFnMFsO6CwA
	 GF/jDB+UKK0g404oHfwsoXQciinKTzhz0Ow59S+OG1NjE87aXjVW2JUn4bBUIzuDsAcYm
	 DdBel/YN84zANiUuVW74JqmROocVi/eiaGjApvnb4KPVMhlonuN2hg+50gIPMEjkf6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208411;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KccksEZ5j8nqiagi5Bv0oSGqCTJVzKmWwC8YAHQlFxk=;
	b=46uxaLXL2wDjWdoJvZXIG5+Y5k3gCcvJ7AesQIWjU8dv+W2Qu3VD2mnNi8iZfcK3/qEy
	 ZyLpstQkTs18BJIutIF9rTaTgqZT78BK3LTZiEt7iZaf+25lXVOcZQKVlhlse+vQxagia
	 1UHr4j17gIjTo6Q67IqshlH46os5l8StkhG7pKvY4PgFTq/VQ6CSKGZQdf9mSS85R2G5x
	 Q3Of9SRZm9Nxipw9bHBc61pCwZhYQJ7uxxrNu12YZTXYyUHc3l+SwqkeHSH501qMBlObr
	 fbDNiBTCA1TXghK/386YVCoRs1DCMS6x5RPJK1qbfzLSmDgaZnSAdnTIle1Yj64GiQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HqVYgsvr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aBQhLIVM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16377606A691
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 10:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16377606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HqVYgsvr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aBQhLIVM
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pRQn4111147
	for <linux-scsi@vger.kernel.org>; Wed, 2 Dec 2026 10:46:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KccksEZ5j8n
	qiagi5Bv0oSGqCTJVzKmWwC8YAHQlFxk=; b=HqVYgsvr1FEznENpOUHZhfbkVGd
	DT6RxHzQsu/ZADcVqwVOl220/g9hEXXqcR34fVgWAEYrRoxFEokQvfx+qWL/4pK3
	wcW7tLVjdoCUK8If/yyXFxINvuW7HuMKuSPdpIzlclFb8nvZnI1un7wW16T3uOq5
	Yaxum57WVikAqEmIoz+EslO1NstzWf1/0Pa0fhYvkI/bcG9QuVR/H5DcVb1au0zp
	jo4Ovn8t2BkdSgfllYdCYQ6p18FgcEfbpu6xCmbG+MumqRz6HGBf1eU8EX7mnThB
	+xxcANIocxPjh7dkLRuPs3MGHI3IKD8dngZ2lSyJEt0p0n6t5bppELeddlg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vkwqr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 10:46:50 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b55745994eso3357896a91.0
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 02:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796208410; x=1796813210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KccksEZ5j8nqiagi5Bv0oSGqCTJVzKmWwC8YAHQlFxk=;
        b=aBQhLIVMbOoEctKHfbYxu0EODS9BE9C7d2MyQiImv6J4CJy9ICZVyu1poE7KMI9PvG
         /RXgowPD8qqioItJs+c+w6KvTUZmRZqaBUQ6ENWkHd6xXkN9CKJ274cdy3lRQb3Yc1UA
         +Cimf4lvkd/A34htvxZ9YWdGPb8VVbRs675yWTzr3G84fhIKVnnGz4NQZfBbQR0mWtJN
         Gji84QqHB+EXF0LVeI9mGOk3XHyO+wEALE6QpUeMx6DZHv59VFJheNemTZhIyX5w9tkr
         uGRjlnZ72dO8DxWgZnFAsRcatPxO4KGE1sQKOhkj593cGYwanaAoVuG4QuzIH9UM/wQ8
         VL2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208410; x=1796813210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KccksEZ5j8nqiagi5Bv0oSGqCTJVzKmWwC8YAHQlFxk=;
        b=aV60W6sbs0sQyhD8t4EbqTtBqwt48OXv/q6lhsrq/ztc4kGspk3Y9Rvg841Urnk0f2
         T61wVxWpcTsUSxKWSdBTCEDQ61LGRi7bW1Tw8RToTY+q5twZdwE8UnWmrDzKecFh7LQx
         U55bu2sTjf62oTbnqocfa+TQvhEbSpfXm1w8Vgua6iIWxPGauIufSJnmh0aNbMI8P2TT
         8PhKwWTPXMPRI1UGiTJf7bp8r6Hs3LXT2LYM+YMRgw1NGeBxP9SA8h12cwBNTumflbcT
         Dcm/zf8FKLM0+qv9mPjTCopTr5GPc01dHXRLIBFUs+RdaKjjDw2vwlVXPnIwVzSQTHFu
         gsNA==
X-Forwarded-Encrypted: i=1; AL+hErHcFNMotgshtTV/r0LIiZL6fGHX5dnfgMGeDrCCd6db/RCCC8kpDsLib8iF5vREKlIvfzNzuaGpNnWD@vger.kernel.org
X-Gm-Message-State: APuU4Z9DAs2MgjM3DeE7dSUgGhK+cdCsreqHmEyMCpNMCST8SPegf7qY
	BWymhjp4d0ZDt9RONin4hFP56QocexBC+mENLSFhEHoUXO7yVTrOWEMw+WlmG+XaDxpbTFilGnu
	WJT4HcBcLfOxXKkKFx9GmZeFj02BCLjHeStZM8vBugkiaFl9EBsLM1qdmsDhmXLnC
X-Gm-Gg: AZFdTZf+k+wIcVh3/6Ue+Zzk4LSdBG3KrslWhGImTK2JGwLbsts/6KxN+RF9dZ+YH4A
	V98SmRqNS9+imGxxtG/TO/sd/VFhVy8fEE6/tKnpDKux6+iQ2b7hKO2L6TwgngdTPcC0hivAVNG
	R9uZUDiwIif0aqxHLS0HZpnPcfVL/yHVfokf2x+T0FIbZ6ZOoMnNYLamx3ID9DUTd/o1ioONNaw
	4HlkRxvikVmnvEF/RAhECG8db2CDUJtTjeE8LogDugFhw2icuFCrmDQaUCTxl1Mlm/B58kwrZaP
	DP9AdsLTKT0umi2kYPirk0VceFXIlIhuzctbWFEie0Y8/WtB7EYIKr4HXzpC2/HBCJX/MC7W+pX
	r40JVXMf5K9ZELqmN7+P724em0YBpOTiceWvGlCtq+ttgyOX7SlF3B45hzKAQBSx94ITvpuQYGI
	yrgA==
X-Received: by 2002:a17:90b:4d0a:b0:3b3:b562:899c with SMTP id 98e67ed59e1d1-3b41c8dc9f1mr25925135a91.9.1796208409713;
        Wed, 02 Dec 2026 02:46:49 -0800 (PST)
X-Received: by 2002:a17:90b:4d0a:b0:3b3:b562:899c with SMTP id 98e67ed59e1d1-3b41c8dc9f1mr25925120a91.9.1796208409262;
        Wed, 02 Dec 2026 02:46:49 -0800 (PST)
Received: from hu-mapa-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40a878d50sm65231968a91.11.2026.12.02.02.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:46:48 -0800 (PST)
From: Manish Pandey <manish.pandey@oss.qualcomm.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Naveen Kumar Goud Arepalli <quic_narepall@quicinc.com>,
        Bart Van Assche <bvanassche@acm.org>,
        Maramaina Naresh <quic_mnaresh@quicinc.com>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Nitin Rawat <quic_nitirawa@quicinc.com>,
        Peter Wang <peter.wang@mediatek.com>, linux-scsi@vger.kernel.org
Subject: [PATCH v2] scsi: ufs: core: Apply PM QoS vote whenever the UFS clocks are on
Date: Wed,  2 Dec 2026 16:16:37 +0530
Message-Id: <20261202104637.1339868-2-manish.pandey@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202104637.1339868-1-manish.pandey@oss.qualcomm.com>
References: <20261202104637.1339868-1-manish.pandey@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfXzIjIXEZNqQ9m
 ReukveKq6alUkI5O0kLhel/Ir8KgHBlNJQA8z+C1rA6luGBep+/8ZTdV9KJKmjYpDWwhLZMCWkf
 38aBRaqr/tqTvE+vGBoOd6JL+2u3NN4hzzesO2dtHDfWUXQCCHyrmN+Gzo4mrjMB7iAj1O2m0rb
 R12ggzysKKXeqCdB7QYEFeTaSWHIOznwGaiVYlt8h5SnCmimDOdEYWX+e9ok1Z5ntsrl+owwIh8
 T5etTuGAjWw7rq9hRGALEpJEJ9yiSozkBRRl/PE/PEVr4Kl7Zr1VdV1FilPTzrxqOt+/AYB9ARy
 zvRzoX+S5vZLOXCbVyUp+UKkOd7sFjQVjtVDrT6etnr8anPATm3xRMv+kGTrygCfuG9Kf0dqXsN
 Mcoq2QetoW0xGsWDBui8h3uckrKbYUOhHPNK5Mydno8hoFokPnIwpb4fYfCKBIwFYY2YY3o4Qz2
 FcgOUi6hGIJrVwmdPcw==
X-Proofpoint-ORIG-GUID: HjUX8KQ-Q8Gqb0O1WyvUarxFDky3bkb4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX29Imdo1ddeix
 3KtWsdjDgVPpY5CRXrJ7F6pOy1dvt3x+EncV3ApqNqE5MxSUCSRPoMr04/pO30Sqa8rvIgjV/2T
 VO1UBkXGxaM2sd2cZInCfZvuPhQYB/M=
X-Proofpoint-GUID: HjUX8KQ-Q8Gqb0O1WyvUarxFDky3bkb4
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0ff71a cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=3-iGxFB_jTxvhDlmoOUA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020042

ufshcd_setup_clocks() applied the PM QoS vote only when clock scaling
was not supported, relying on ufshcd_scale_clks() otherwise. But that
only updates the vote while scaling up or down, and a scale-down drops
it while the clocks stay on. The CPUs can then enter deep idle while a
request (e.g. a Query request) is still outstanding, delaying the
completion interrupt and causing command timeouts.

Apply the vote in ufshcd_setup_clocks() unconditionally and drop the
ufshcd_pm_qos_update() call from ufshcd_scale_clks(), so the vote
tracks only the clock on/off state: held whenever the clocks are on,
released when they are gated off.

Fixes: 2777e73fc154 ("scsi: ufs: core: Add CPU latency QoS support for UFS driver")
Signed-off-by: Manish Pandey <manish.pandey@oss.qualcomm.com>
---
 drivers/ufs/core/ufshcd.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 00a7637a1487..cf13a1ae1730 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -1204,8 +1204,6 @@ int ufshcd_scale_clks(struct ufs_hba *hba, unsigned long freq, bool scale_up)
 		goto out;
 	}
 
-	ufshcd_pm_qos_update(hba, scale_up);
-
 out:
 	trace_ufshcd_profile_clk_scaling(hba,
 			(scale_up ? "up" : "down"),
@@ -9964,8 +9962,8 @@ static int ufshcd_setup_clocks(struct ufs_hba *hba, bool on)
 	if (ret)
 		return ret;
 
-	if (!ufshcd_is_clkscaling_supported(hba))
-		ufshcd_pm_qos_update(hba, on);
+	/* Hold the PM QoS vote while the controller is active to keep CPUs out of deep idle. */
+	ufshcd_pm_qos_update(hba, on);
 out:
 	if (ret) {
 		list_for_each_entry(clki, head, list) {
-- 
2.34.1

