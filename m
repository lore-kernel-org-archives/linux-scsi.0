Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199310;
	b=jLMAWQk5RpAi5l5zbsE0ebKo68t7f3wvTVAMuo+dXIUgTdkyiY0jTeExIZPgHSVAMBhb
	 4/mGmMF5K/AFG/iv2j1WQcVPa5pcPfGd2tn4dZNFA6/BlTciOnFDX6gCAPY68gXPbhJPz
	 u/kuL/ILdGB2jRusUuXXSNxTBmH0lnXMoXCziJAYPlAXqLzbiJpCfSOgO5KFoXvCDlDZ7
	 65aMOWPU/59BqlNo1r+3qFIDy7bgOTydRDS2lqWOs9/Y9/vs40iphfA8uhwgAU7Mw+wFf
	 6hf9Q60xbMmOO0cWAJNlmU7e2vCQQfuZass80t8lwKT0x3x9qHROK5M/9toNMITzCRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199310;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=73VLbFrFB4O6RDgAH5B6wMazlrn+OcvjNvoR+iKCSWw=;
	b=FQMSlxu23DZnlWSgHpvRTTg3xusXgPF6+S83YovNUL2ljA6eMljovrpxL1PWW6/3JDK2
	 bwp+KTfAZDKm/ZGd0DYiBrjcRNTLQIFg/0vk3mHT1JqvCCAWco4Wi0iOt1evbnmCHWWzj
	 QxlKdIpuEJ1dr7m5WYjC9705Mx3CBodXUKi0Ia4UACRCR7wxuFvfeGYiaJBLIyG1ATkrx
	 Vzl1kQJJ6k+SERpUsOXojodfYCcejLqvr08hoLcPDHw7Ah1+VPCjB1nu0k8VBIvsZ+j/Y
	 qEhcTdgM+j22T4+boyMH4S8VfD8Fr+6/gegt7BJ/B4EfNwoDbR/1jXBlyflimYjmC6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6Dyu7ZU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RU+uvuEq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E141606A33A
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 08:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E141606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6Dyu7ZU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RU+uvuEq
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p5je2201520
	for <linux-scsi@vger.kernel.org>; Wed, 2 Dec 2026 08:15:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=73VLbFrFB4O6RDgAH5B6wM
	azlrn+OcvjNvoR+iKCSWw=; b=d6Dyu7ZUR+m/nYgEmDkcK8PtT1SVvK/9MxOUsY
	VHJqzZCizCpzhEaVMLuInLR5ccUnAhiSOZ2cbRQ841Gxo0LSfWLMZjmvzffoiYmn
	LKauu77s1Mji55LZcl2dIs04tLb0HgF+MtteCNbj2lLkcfq+44G5BJ/pCeJ2x4gn
	vCHfR9VUlS5keZ07nQQCpdz7L1LiIP13IC+nDynzx8jmlnE3aWDZEtG4SX0WYhwQ
	BvqQB3LLdRKGTK9ygM8T83xLNs64Gg6H12DY6WkegNcmYvpRNEPxyRChlpMo6U37
	4J77XDeRabtViWzYSHN9VAMEOiGoEnvHpaTxIIOtvDz0ZRgQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3hsa3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 08:15:08 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3425098ae4bso12374584eec.0
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 00:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796199308; x=1796804108; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=73VLbFrFB4O6RDgAH5B6wMazlrn+OcvjNvoR+iKCSWw=;
        b=RU+uvuEqAF0YcmoeKVi3TBQOhxGs2zkuQR5n4Nh8DbtlFN2TIgqmNpicPXgJmf5NgM
         311mQupDq4K4lcoo3DXm3gRQNcNS2f+N6JcKYh5Oku+v8Bq1bADPXr6Pzo60TNni0V8z
         lff6/SXTCQkJx00k4OEsxF6Wux7O4QHPY2GmgwK2dmuasfI0ESC0uuPIlN3Fzlr8YimG
         36gCNerDAgQ1e2hP/+fUUGDmn3zbC/JOMqraIGJ47jB6iuDAzZlE3srSjgvJBP4edjkC
         OROfBryyHdISRlnkZ3wZLLW3jm3sU33WwJacazDSaAqbdOZGIxZ1OXnStr19BSLk6T7v
         FefA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199308; x=1796804108;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=73VLbFrFB4O6RDgAH5B6wMazlrn+OcvjNvoR+iKCSWw=;
        b=jLBUXynJFRa8S8dRSuAmG6KObZ8ce/kMzxhRaa8ZYiNCsaiJ5dsm14+KJDZkVkaUp1
         hQ/jX4CKB1a2oPVYL3XQjtTLJcw5G3TNXgNVZTJXgOMp/Q92LvXeBgSfREglPrVpPIXB
         686edTRnAhhdrJMflNEyK9Fb4MRufnURpvWScPeSQTCzUKoJ8HcZOQRINgRte/2VAIey
         Ulb2UURtZuw6d62V6fMwD9T6B+Ga7ru8+6wSOVpGfZ15X0OGoDWwzE1GhWdlEz5ZsD6W
         633W2FHH6NGVmby/+1mYD5OeWbp2ZRmruCY91kQnZIVFbjrSyjzjRbzIBg0tIxeJdzR9
         mysA==
X-Forwarded-Encrypted: i=1; AL+hErEXSTLkJhKnwipUpWe8faMTbow8yUvYtt5WUnOErNZRYKajqGxax7EiPQYI3KkIqc9z8vuvr908IorE@vger.kernel.org
X-Gm-Message-State: APuU4Z9U3H0JWFHT4H1RlQSbi6MANT5J7ZdV/NpUdOfmMKkV+ehJ5hYg
	zrMgaSJgMJ4i+DNMkiCQIPSv16K+ZMlKlvKLDptN3r6XoOLwkAjabA8nb6KsPBxXTQ0WjtA/wiz
	VnEJ86g2vjwKWms8plVrThfmwteWw/4zcozo2qWtAROMHwJ3lg5xzlYecTwmXVZb8
X-Gm-Gg: AZFdTZf2c6m4i857g5DUAnf4yWrH3MRdldFD2lWwf+w910mtZpF125wjqao8aLnzIrj
	AknZmRkPcz8hpjl9WnPdmPW69avG9aXqL93JOHeO2mkni7ww8Pd35KCjPCfazsqT/BwSrk8QyvU
	PKnmD/qEtfWY4JHk0bR1QTwBFUNRBFpr9c8H87z3VjsNttIxtEY3AD9LoBm1L1eIElz2Rut6H8C
	c2Nt4oKcdmsKru+VrD/nFlYWlS83pDo1nwTlEexFpOJQLttFZrwuxrxg3oOD218VcqNjRFBzbVA
	LEUyLtkrjzdztosJxSZRv2xoF/Xi5WDO/au63J//eknpgzTiwzH+vlZ8u4MaXqimSpnKar1jgwU
	bGztkqbnNFuA9Pcshv8UWILAN9Z4Zxau7H5FLLCdW80adFYZu+8WT8jufK6IRk0bLrCKpvHV35v
	oqIpUIp3gRWA==
X-Received: by 2002:a05:701b:4583:20b0:1ab:cbd0:1c96 with SMTP id a92af1059eb24-1b55247f0e4mr36037000c88.4.1796199307720;
        Wed, 02 Dec 2026 00:15:07 -0800 (PST)
X-Received: by 2002:a05:701b:4583:20b0:1ab:cbd0:1c96 with SMTP id a92af1059eb24-1b55247f0e4mr36036968c88.4.1796199307204;
        Wed, 02 Dec 2026 00:15:07 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm88145403c88.4.2026.12.02.00.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:15:06 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Subject: [PATCH v2 0/3] ufs-qcom: Add specified gear support for multi gear
 scaling
Date: Wed, 02 Dec 2026 13:44:57 +0530
Message-Id: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIHTD2sC/yXNwQrCMAyA4VcZORvIogzxVcRD22U1snXarEMYe
 3erHr/L/29gklUMLs0GWVY1nVMFHxoId5eioPbVwMRdy9SiP2EZDF9hnnAq46IYxWW04EZNEY8
 kdOaenPgOauSZZdD3b3C9/W3FPyQs3yrs+wff6qksggAAAA==
X-Change-ID: 20261201-b4-ufs-qcom-multi-gear-scaling-30e082d0aeb6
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
        Ziqi Chen <ziqi.chen@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0fd38c cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=WlcqR77dd5VvDQ4quV0A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: 78kMHM1rSuZd6qP7JutRT28qVs7StqWe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX5Hr9IZbc3toh
 L9jDUz8+X1+ghMCnHJZBVGefgPQsIpQYIv4dpC997P4qbZtm7aej5IHfYiTq7Y0DJsAJ5ODl+sC
 joDNy8gahZ+WcCpBO16/76uypUu9FpY=
X-Proofpoint-ORIG-GUID: 78kMHM1rSuZd6qP7JutRT28qVs7StqWe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX6kh/sZ/BnTbJ
 zTr0eA8u9rCot3hpmmXmFG0AhSmoWjnOQuCkOaWosHcVoxT6lnf3/eJdL0KTn6MReS3G/47hYgM
 3JLiIx9UtkPR/LwBeMXnq7DVOjhvYZJkKAx36T37fX+js+qP55H9I0/31uLbTFsTZyJ9ZOwmZD9
 abBig0Ha0iBrUPLq1eZ/QAQMyIrv1NLJUtIQQmADzfx9NFPRVlAZ0MqKljiVE4twMXjdwZxpVFd
 4Ouh6sYH8h3oRk7WV8ilmQifEJvW5xxN5WsEcWW/jeUenQNLIe07Zn1dp6epcDbHWf5+BpqMs0P
 xSDP4Y+QOc/WI39DsfFSbF0dnYOg/+/+e0xU0+SSj9i86Heq2Fx8jTlAycMpzlO3HpYIf5eR59H
 j0MTd0tcMDwxSirPP7WLtGyqc7/T7yAxFovmeYaiJhTAMIj3aqFTIB3xO/Hs8Z6o5l0gRqShlg3
 6c1aXT4Wo2wF/lWit2A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020032

This patch series adds support for configuring UFS gear speeds on a
per-OPP frequency basis for Qualcomm UFS host controllers, enabling
more flexible multi-gear scaling.

On certain Qualcomm platforms, the UFS clock frequency and gear speed
do not have a strict one-to-one mapping. To handle this, the first patch
introduces a device tree based configuration mechanism using the
"opp-level" property within the OPP table. This allows each supported
operating frequency to be explicitly associated with a specific HS gear
speed. When this property is absent, the driver gracefully falls back to
the existing default frequency-to-gear lookup table.

The second patch applies this configuration to the Hamoa platform,
assigning the appropriate HS gear levels (G1, G3, G5) to the
corresponding OPP frequency entries in the device tree.

The third patch applies this configuration to the Talos platform,
assigning the appropriate HS gear levels (G1, G1, G3) to the
corresponding OPP frequency entries in the device tree.

Changes in V2:
- Retained Reviewed-by tag from Mani on hamoa.dtsi
- Drop __func__ from dev_err() [Mani]
- Fix variable declaration order to preserve Xmas order [Mani]
- Fix opp-level validation to check OPP_LEVEL_UNSET 
  explicitly [sashiko-bot]
- Add Talos DT opp-level entries

Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
Giri Prasad Goriparthi (3):
      scsi: ufs: ufs-qcom: Add specified gear support for multi gear scaling
      arm64: dts: qcom: hamoa: Add opp-level for UFS gear speed
      arm64: dts: qcom: talos: Add opp-level for UFS gear speed

 arch/arm64/boot/dts/qcom/hamoa.dtsi |  3 +++
 arch/arm64/boot/dts/qcom/talos.dtsi |  3 +++
 drivers/ufs/host/ufs-qcom.c         | 24 ++++++++++++++++++++++--
 3 files changed, 28 insertions(+), 2 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261201-b4-ufs-qcom-multi-gear-scaling-30e082d0aeb6

Best regards,
--  
Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>

