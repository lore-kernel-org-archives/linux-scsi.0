Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204779;
	b=rDAK1A+Se7Dd5mbu1xDxW8XoeildOkPPIQaozwpPtHKNv6wdnUsBD74NyBaUKsFX6XZF
	 hn90Ee+QD+/upGvcg/M6ZGmRsnPClLBg/RLUHjVxeW1BTa1wF0zRItQ3+aBqJ3rDPH6Jv
	 d3TxH7ZHO1KjZMeA/MkgtfTS+v0b+OYq51IbYoHnn52QPwHGLaMpQqhQk2dYIuC1Sj9if
	 WRfdpSh/Jx6zMaleW4JW3Hjy+cRMBx7xGmEDYI7i487IdextNlhG1AdhiZsawAL+eU5BN
	 fLHzwxVt1ymTTIBZ1DK0bhirLxy4xOjT6kBFf5HXYuVfbh+cDCJKrVU4FVxN/Qb6AoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204779;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=siakpYgO5oSOL7afcYes+TeGZmoQTAvZW5N8Z9S+apw=;
	b=J7eukWp1TZfprO4l4fsV6qa0HlZC/f9UT3C/fhTlDobHCG43McQ1UX9kfHUE1pMyi/zs
	 2nzBCVGd4+ui7Lctz9HsheLIILtTUoXYX6e0XI6iHKUogPjS+HmzBOU5YsoW/FfAEFbbq
	 nq//jpd1Qbn0upkllHlMBMYlaproK9dNjWIDYXb8WUvpSzFjgTxeLzx46mfaEbMYNQiDC
	 FHMgVsvvp5nFw/2b5b56RrGpXaw+rtfWjT5cCmp17K4Dd7pqvc+TOvvRLIo0hGxE+QQbT
	 NqLASTAJmIG6g4+u0otWHLtb4c+hD5XlUUrrlWmRqoWcOKD5RteZHRz6zyevES4lsgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IShvpbJF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yb2wfGbv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47672606A31A
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 09:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47672606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IShvpbJF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yb2wfGbv
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p99l018889
	for <linux-scsi@vger.kernel.org>; Wed, 2 Dec 2026 09:46:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=siakpYgO5oSOL7afcYes+TeGZmoQTAvZW5N
	8Z9S+apw=; b=IShvpbJF8BT8ZxkBrbWAjtk17en/UCdBIR8/k+rB5+4FQgetyf8
	twO193dcKP1+mUuM5v1vvFbkQTU2XUE/7MlrHz7+srkZPd4fSGlwtaw7BMQfBmwa
	5+piGYsRWQi1+WUd5e8qkMINN7bHhazyHzqs8QHjZrVnlTgQ3LkEI+/33+IlqlXu
	en7WANs4FcduRsGPr7YgfvRI0fKWdbn9UVdcWSr2N0QdkeOx+CvgBF+ho+SNmRpt
	sddiaRp7BR98uk+2XPf3DPVPL64UMYayjwBtbpfUNS6AdwMKcC5B2sfCq7ew2Etg
	HE8BOROFkIO0gqq5X+ejq4ISmTkNfLFzzAA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0auxc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 09:46:18 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so108406565ad.0
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 01:46:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796204777; x=1796809577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=siakpYgO5oSOL7afcYes+TeGZmoQTAvZW5N8Z9S+apw=;
        b=Yb2wfGbvD5rFRjdcqbpllQ+cLqY/SNLAkHVzU4CwlWpSMXmHGyP5EkGeG7hjf4xPcc
         7jK+GrEST1s0C8MCuiS2jHSyHquueWU0iV9NauQBYmOpOICp4ZY/e3bKS73QBHyECWpj
         29V04XDLb9o6MpSpG2XvSGlc6zgtTAMIT3Aq+XLhC1U5hEFcmz3ywbuSyQjcgnP5izGK
         MinvvRUUBPkEN/9Fgfv8tNgoZCMGg229ftcRA8+9nYMw0MWaQbrQRJ0glntfcDZYvjYk
         Fy79zkB/UGoGltHBxpNqFaPDp43d7NON+6ldQKZZ4DkoDE0umkn5Qwv4R+AJU6engFlf
         Ym5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204777; x=1796809577;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=siakpYgO5oSOL7afcYes+TeGZmoQTAvZW5N8Z9S+apw=;
        b=VsRZRvXNz2cvPp6KuicRkpcHqQ4IMHLASsXkA0emeFjI54OCUKyPhXO4zFj3p1efUp
         Uzxg0McyQmRsF30O54EB6rc8H3DSsY5qk7jkEKv8OFjLnhSQQ9Zeo6NWWgJTvup1Gs5K
         +u9kWpEZFqEf7wpNNcMkkWHmsb6pWGElVRCCQEUJY1iSwhKeNOtrP3OV7GBnNBrMk96D
         ROXwozJ7aRNkvtmnZvMsdAnI4AJ98anQCcl/ZVljLVHO2AQpaRK/sUA7SwMCWzFmzLNv
         vLToYKNoLbfGN2/b4otCRmfLMKBWiB3xobFQH4e0EGiz4cV4E92ifQN8dj2pzzEEobHE
         eJtg==
X-Forwarded-Encrypted: i=1; AL+hErF2XfEyR0McSCgp2J8mEd8XSsreRuRzRcGNa+SWllUG/L+tLBeQp6BMZIPRY1iWnEfBFpXbIkHVrWWW@vger.kernel.org
X-Gm-Message-State: APuU4Z9/XKAkefRQxjLEgYNi3XgeOKGJ/W7N3SMIdbh3iX7gFeZxUA94
	6xf5j7iwNSpCFscMkpH+vVWCSTJQY8053fOr0V/dywyGsF5Ie2Cw4/uH+YuAdWVnYuS7Sgs37Iy
	1wwQpYHBdYj3SaH5+qrcpiWh/4A1enXhKMXvlFU5foW83QsL5WfA0F/P9DUhY2n99
X-Gm-Gg: AZFdTZdj34wOhFjtFKWJoSJoNcw2lYY9p2f5uACP/ZBDLaZ7TawiHl3B4PqKwTJQxPs
	EXNpEfSLYX/GNDVr9wY9BazG6uJV4Bxua6CfoGmkn/xzjnynWrZ6xW+0jB8QMGbvFpGuB0279ol
	tGr3VCw3+bhknSmFTA1AnhwLVyk2uPD97iRXZEQ/q07zhyIayKT7f0EZdF15nOib3XfbVGw0LXr
	jdv+UhvehSpU5r9j/3hYTRNsEipV6vai4x1WRKhrnnjdnEQE6DHjzU2SYsVbIRTd9RJ+LZdGgb9
	nbdHlxKcgUM4kNqwSaGo3FsLsDWupOX5Yxt0wkZEE07+HM94d9vtPEoqB8M0091yqrzlG5fG4CJ
	dpAc6uMSuFf9Cl9g7QVbvcMDeDHuU6tgawokYQ/WGeOYjUoKxuuwOjBBaHZN/hP2T3X6rx6TTO+
	wWAw==
X-Received: by 2002:a17:902:cf04:b0:2f1:73d2:801 with SMTP id d9443c01a7336-2f173d20f8dmr26518285ad.29.1796204777112;
        Wed, 02 Dec 2026 01:46:17 -0800 (PST)
X-Received: by 2002:a17:902:cf04:b0:2f1:73d2:801 with SMTP id d9443c01a7336-2f173d20f8dmr26518015ad.29.1796204776654;
        Wed, 02 Dec 2026 01:46:16 -0800 (PST)
Received: from hu-mapa-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215e2sm200264665ad.63.2026.12.02.01.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:46:16 -0800 (PST)
From: Manish Pandey <manish.pandey@oss.qualcomm.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, linux-scsi@vger.kernel.org,
        quic_nitirawa@quicinc.com
Subject: [PATCH 0/1] scsi: ufs: core: Apply PM QoS vote whenever the UFS clocks are on
Date: Wed,  2 Dec 2026 15:16:10 +0530
Message-Id: <20261202094611.1287298-1-manish.pandey@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfXyo/yd6XvwB8h
 m9Me/5Llj1KzsNAeJ0//1abR0sH51v+DL8Rh+3k6ic2/APTeoBjfM9fwX/8W7jn2/BRsLmhrA3C
 mtJTwiGR3c//jdAelzJbG9UbedzrLglPcpSJlvSqVcBcffHofKmpEKdY/fKq1qpftWDietqWLse
 HKvMGJoMGhNHVpliwBtd6O3UlEoXK0K6xrAMRt9IgrSSd4DNGNBjv/PIwZ9eGNVvPVqokHMcdx5
 EdMIOld7po2L6LIyRuw0exx/rp+aQPw2qT6AlY6F6Kj8A9FO9uRKZpEJcgjrbLmZBAsh/abiUGz
 SYzSFWsrPEka3apWDmyb5ahWp3lDbPgQh5tR9Sk4f2u2gy7cJJdBxQhl7DByZu4mFia4XE1c7de
 HsizDy0H9zvnbtmNBk44uDCPuROBY1EVxD4Ip9O+Yt0X7DPXmeKHDgRPAOT9f21b+Z+W/NtwTsy
 ScI6ZgDrNVmqiB1tpJg==
X-Proofpoint-GUID: XOL7nR-YZCQZ1OgEpKteAEDUYWjf3ZVw
X-Proofpoint-ORIG-GUID: XOL7nR-YZCQZ1OgEpKteAEDUYWjf3ZVw
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fe8ea cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=bJBzmEEQuQiaTAaCKQUA:9
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfXxZA1p3l0nz6F
 LRwfuHGQUIhCTDcGtLZrtf4HCP0x2PVvXFptjc15NKLB9OfG2OcHD7DcQve+TNEbo3F1zj/YjmA
 R9yjsKeKCskIvJYySWMuInItvzPlBYw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020038

ufshcd_setup_clocks() applied the PM QoS vote only when clock scaling was
not supported, relying on ufshcd_scale_clks() otherwise. Since that path
only updates the vote while scaling up or down, on clock-scaling capable
controllers the vote is not held for the whole time the controller is
active. The CPUs can then enter deep idle while a request is still
outstanding, which delays the completion interrupt and can lead to command
timeouts.

This patch applies the PM QoS vote whenever the clocks are on and releases
it when they are gated off, regardless of clock scaling support.

Manish Pandey (1):
  scsi: ufs: core: Apply PM QoS vote whenever the UFS clocks are on

 drivers/ufs/core/ufshcd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

-- 
2.34.1

