Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026568;
	b=s3GjhruOErWXYuVWSdDiisaEqY3GKuwxcHgBfVap1JTnKKQMZLbKNOjrkszcUvo2n0gq
	 YkayCI1uQxOGqkSKGq1qAj4KisYWl0mHVtpKJNULFrbivLVpE57eRcu7QIBttWcYseon3
	 RAwWciFt7/ZLRQ3wbSbXY+gH8luT1yPxMIDh0uNraKZOh55jHFeu8EeZB1tVQyMBTZIxq
	 vcJ4sQkeFCqWIOGShgfN3X0TZh1oWa82rHpbQp2VBzMGMlTd2VRCgeRd+Jgzm98WfITd6
	 fehKBsOBVH7twr3MCk2eapGjsQeK7KrciBQeg+Gi7AvZZ5EZ5gAWnQ9x7043QJ5c8EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026568;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B6h9M+761lfwFimwCMquegYcsmtf/iPvUw85OVSNK04=;
	b=DjgcgwGhth1WAR2xacS3IlhnerAoQSTvE9cOn/v5Z2nuL76pESgAxftWyF/IXYAvLU0Y
	 DlnQjOU/n9Ucv82mfHw4zTiW0WGN4fKU7KrDLHmckzSFdblm2gdc1SJFsXncvTLHxN6N5
	 ee0jx/cq1wCID8YhSbLYktu6dWufbPziM9Yuel4Bg6ArseDPw+eVqm3v2IuU6MdcAiiZK
	 0sMIlmZoL00gj4zQYvoYqteF4Bi0k9ttn/d1uU8+T98HorKAIOVU4JFT5AJINAjk1ErgV
	 +qsFvPVXgfqkx3UoSBUPbGeD6ntxfbSUot9T2oOv5KB3zDFueJvuGCOrd2US+cCJS8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aikHQ+bs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i1Jkt2zS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234CC606A31F
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 11:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 234CC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aikHQ+bs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i1Jkt2zS
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNBSg7U4125997
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 11:49:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=B6h9M+761lfwFimwCMquegYcsmtf/iPvUw8
	5OVSNK04=; b=aikHQ+bsQG8kRoQVCSw7gI0bdnqx4sp3blaYRpgHD5dT0oioQKc
	xXakGFyz7F4d4zViy8ubQwxBytB1Xv73Yy7RPQAeCxciJAEW7WILb2fjvf3hNk+i
	BCoRM0gYVuSC4n9ZX6Zbcbkc4BPSBzOhIhxVzYrxYsfx2ZEVYtRhCHdhWzgU/X+D
	VAKqbHtMXIMa6kbhnI6lK7It2VFHYoAPzcyvorDXpBCmny5rPhsaOsfESlzh3ch5
	ZuECNo3kNCUYra8u2RigEQkrH1EUW7pAmGdRQTEt3HnJt6Ot0wJhDMg0VKEC5Qgm
	7+QeRLXMGOeVQvXUfdAGtf0drDXDMTB9lKw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp261e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 11:49:27 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f17334f36fso17008565ad.3
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 03:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798026566; x=1798631366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B6h9M+761lfwFimwCMquegYcsmtf/iPvUw85OVSNK04=;
        b=i1Jkt2zShqXHo/+RCdAsSl4CDK47iuCbTOC2bNvDivksBIbYatfiMBxXzkj8ReqbJG
         gLVU5qGiruNZ+kmaocp7aHYenDvBYLmjn0aTkA5XIFUZG1rtdwVMOVvWRCCBu7qpyhpo
         S2ZGGKcsp06dX8/HxN3ZSpyVzbO/FkL9Nxiq9VYwFlI0mowHXX2TV6lGp6tYG5dntNml
         hsnd0CG20mrNDSb8Ml6dYgLtR2d3HXxeZ8bFZz/DI8miLFXtP59K/RE9587UJSQ3JI1f
         N4oujVkS7s0GtvSn1uspHDIFGJfEwL1b1nIxATJupGhYbwBlfXesgriJFMkQnKfrp0hA
         znbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026566; x=1798631366;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B6h9M+761lfwFimwCMquegYcsmtf/iPvUw85OVSNK04=;
        b=zWl+FMoYgg6GD6u6ULqGehtnOxB3bo6kdrOO7MhEspS6thUBauQzDaJLzW/XgoAU4X
         qLtmzwivBJdQJpnEpSSfHN/WuN2j68UGVLnSyWvpUgO3Q9XTLIjBoHq8K4pmDdGD281h
         FN9aGSlykAWR0Wr5tMq0CyoC3pmEXzizQQT5ybOy6/kRmLpxECbYClbs+MhGNdpOQXGU
         pHPsrktccau5kf6SLmJ5clhQnICqTnMt/k/Exb3A0agwy0E1YF+cGU6kYiePc/9fF6EH
         7D5c7uUqciQtwwQm8j/kISEcKk5tLR1O8rMBnkLJangCm+hxWH1RY6/naR+JUmh8ELDI
         y0Wg==
X-Forwarded-Encrypted: i=1; AL+hErGk0Bp/qE5Cn+y284S0/9pVhnkinCQuMHmlAVfDVEVC0fka/5xZVFW0ZY/5uR4XrPhKtm124mPWcR4T@vger.kernel.org
X-Gm-Message-State: AB4q+uHTeL1kWYlrEy+ay43pz+rCIyWXU9Ac5y9idCCfJ95KYh8E3MyQ
	K5nV4xQlJYTOkiZ3OTzXOGjZqgeX9P1s/AquC701/WIjHTENx0MSSwfsknG0pekTF/yCe8YYX1k
	z+wwUTGEzdvH8er/FDm9DqsBT1V+Cjehqu/9WneD+0C42oMegx/k3qcaT0xJJ9A+T
X-Gm-Gg: AZFdTZdPze45uGv/YA4k3R9xP+1sbeAZLd0S583bkfRj2+3uiEfBNRpyk4KAxPiKR/5
	06vl263IIydraJzgByCSYeN8XuHAhGMNXcJOIaH93Ud1GojhMyriR5j4Gi4HtWtOnu38ZBadHlx
	7HxdapUY9XZQIIyu5gOIKceIPhLIl6Gz6HPYRpoqeNpC6ma6bZY1VKhBBoPreg64l2lsD46x2BN
	yNfWGhzDrMadBUxX4Or2M1RsL2+15vHEKwdedlJCT2JJhvSiyNjJNSDZi9wLyYErSmiURBb7yS4
	0K4bnuur3PGulyABz1FKbhf93IPhkzF9R/sg5Co3CoNc1Q/GkD9RzFjuhG8yRWOJBxO4fVjCbHN
	lx/gRr3x83zSj50m8YIN0sguZpazggwWq7dnp6rSVpmBYLRNrRWYCuskhnUE8XQFiYB9REe/BPC
	OerRB21/ei+CCtjxs=
X-Received: by 2002:a17:903:94b:b0:2f0:a904:dd15 with SMTP id d9443c01a7336-2f77210e90dmr42736825ad.24.1798026565977;
        Wed, 23 Dec 2026 03:49:25 -0800 (PST)
X-Received: by 2002:a17:903:94b:b0:2f0:a904:dd15 with SMTP id d9443c01a7336-2f77210e90dmr42736635ad.24.1798026565446;
        Wed, 23 Dec 2026 03:49:25 -0800 (PST)
Received: from hu-rdwivedi-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm92795275ad.66.2026.12.23.03.49.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:49:25 -0800 (PST)
From: Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
To: mani@kernel.org, James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org
Subject: [PATCH V1] scsi: ufs: qcom: Add qcom,nord-ufshc match entry
Date: Wed, 23 Dec 2026 17:18:05 +0530
Message-Id: <20261223114805.2357464-1-ram.dwivedi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2bb547 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=wrtEPkx1dks8rp9XLpkA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: gtLoQltFfPCW6V74Dj_4Ndvku-YUxhCu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0NCBTYWx0ZWRfX6rqvxwqcU+0m
 TH80VGW7su9XZw2DLC2ZMXyOblhykzHEBIBVAnQqPI7S8fNFzS7qiFpLTxUMAEiHJxhWDRPHdU4
 12ApcokdmGzwKBPvDNzIl68HbxXrqMI=
X-Proofpoint-ORIG-GUID: gtLoQltFfPCW6V74Dj_4Ndvku-YUxhCu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0NCBTYWx0ZWRfX4mVaIFazJwO5
 hS2tAsdYhRDTQSPAzvHb+WQlHv8M6/RKpeEPpTtFReEdcHWU1dlCgSNlFby5cf2tNKGDh4Uzad2
 inykbSNjHk/i/lAlccT9SLFEQYWkpVqvAdDtlvuzC8daj0jD1sO/kXurfxN30bL+J4GM2IKscch
 QKzMH166XXKewSQuYyGhjxOSRJ7Hv8Hal5NVApbVMHdoPE5trS3NQH3MllcfPkPl2+4jaawMSyw
 aq2Y2k/+txzHLyWFjMc6/FkUH/461iu9cSoGeRpjoTuKTTOLzwsj42bSXZvzXrIuMQ44H6ERcNm
 jk+wad88hSyhlG5Sri7IfYFAwwtZ86EKNx5btsDuksKw4juNIF+Ket78Ht75k3QILX5kILowpvN
 O6rAW7m8XpLEAtS9kN3VCEcTqLBzyU/VdlD0ej9gNYI9ynYXqh3iVInEYmNunJdlqdi4cOOFOwD
 yvL0/HOvlgIm9soRqkA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1011 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230044

Nord's UFS controller does not retain its PHY state across system
suspend. The "qcom,nord-ufshc" compatible string has no matching
entry in the driver's match table, so no driver data is assigned and
hba->spm_lvl remains at the default UFS_PM_LVL_3. As a result,
ufshcd_uic_hibern8_exit() fails to bring the link out of Hibern8
during resume because the PHY state was not retained.

Add the "qcom,nord-ufshc" compatible entry to reuse the existing
ufs_qcom_sm8550_drvdata, which enables no_phy_retention and selects
UFS_PM_LVL_5 for system suspend. This ensures that the device and
link are powered down instead of relying on PHY state retention.

Signed-off-by: Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
---
 drivers/ufs/host/ufs-qcom.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 6afb8498b8c2..7744f9baac31 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -3063,6 +3063,7 @@ static const struct of_device_id ufs_qcom_of_match[] __maybe_unused = {
 	{ .compatible = "qcom,sm8550-ufshc", .data = &ufs_qcom_sm8550_drvdata },
 	{ .compatible = "qcom,sm8650-ufshc", .data = &ufs_qcom_sm8550_drvdata },
 	{ .compatible = "qcom,sa8255p-ufshc", .data = &ufs_qcom_sa8255p_drvdata },
+	{ .compatible = "qcom,nord-ufshc", .data = &ufs_qcom_sm8550_drvdata },
 	{},
 };
 MODULE_DEVICE_TABLE(of, ufs_qcom_of_match);
-- 
2.34.1

