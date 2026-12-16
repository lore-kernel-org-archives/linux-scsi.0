Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407303;
	b=lLM4ZfMFaCZwEDMzKJVTDQpdYsdzdpsQQ6sjNOyymWxkeK9zRHquAVD8rGHPpUmAf9Wk
	 C2T/38/yJD0xHmla1ROAxZt4BhjXnwjQhfrZX9je6EpDb4mvOnJZj6Ez6BZlkXIV0vruK
	 +UKk5v/chmGL/oVIGT80iKbXKkexHyLY7xF1iF6rCzs/LL5aZtYdMDlFDQQlVI0GA0irw
	 lEJb+vrGxTQjNuajU23O5Um5H5tr07BfdzkXTBEJw6HnMsdJWgKIkrdwPga2vFEZOgke4
	 s28aOqZY4h/ZXtBgLG5Fr6V0j103DHlBWJQVX3nuA4L3A549Me1G6Ke9QLmPyfueGQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407303;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AHuIsTiN3ghxBMqPf5aDOURlSeV6tdUZe5YEgtcxBqA=;
	b=x+jUxOuxJHNI6MxFhgK8ykQTP5477mCDkckkbyjecy51tv0BaUmiC8smoFBvlEn2O4gQ
	 /oDT22Wnxhj/wzA4G7yUFelkGALSZDoaDMGffBoHESBoPgFwhW3St41AC0OllyIG/4sY/
	 ZktT58ZxQNj5R6JiPMthNsDCx878aEDTRgDGzjyPkJX9iN2Vp07s08Gc19RS8TPqkM7X6
	 krRNamX5w3223+uUzwrUw87LG0DRiFudMF1KJnCSR2FG+96ktGiFPLHzDqysthQ7H2LpC
	 fZzV6AmmNHaGVyQPnO+Z121bJx6aTZszX8zxjWFxAmDdKC+BsTa6DQRRH5Wn+Dg6LwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VtMhX7A0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a1cGCQtH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA50606A322
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 07:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA50606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VtMhX7A0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a1cGCQtH
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG24702733600
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 07:48:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=AHuIsTiN3ghxBMqPf5aDOURlSeV6tdUZe5Y
	EgtcxBqA=; b=VtMhX7A0f7itdQ6YVSoOxOZRW5zWSpOyXLj/Mb43Owy0bf1oAEC
	mPabUPqLo6hw/nhc889rQYfB1ASfqrmestRASeUyne9NE8CxNAuhb2NQRNoN9VYh
	S9AmftNLaaQ/lp230F+3Ts+D8ZRzlHAUNwSWpaA3V55FBZ6K1EOsrKj6Yu+55f+R
	/hArkxRGBEn1qbBMiEjEkqXVJVDE94ej1pdw2oWW4rdyaNTIXALHDcTjtIqoeJJo
	G18Y5WQfrwvWi+7lErAy6k64l4d+8nnzdASwLGQszb6E+JiDZoDcmhYSR1lMdv3z
	L6FXH5gLFX+qiEMAuucoPvNMCMJrX+yBKow==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjh781-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 07:48:22 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b46af583b5so290507a91.3
        for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 23:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407302; x=1798012102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AHuIsTiN3ghxBMqPf5aDOURlSeV6tdUZe5YEgtcxBqA=;
        b=a1cGCQtH9zYsZ1MSFu/opJ1VQfyUpxqn6Qb6Qt0zW1pBuccEOH+ZSj7E3GwGMWY8P0
         7WhHstpjDodwqx9O+ro1DAExcMMWcaJzM/+Sm+ms77iSoD/K0ptxpGsrSjH371/xuo87
         54wspNvcJmPFz2M04UsGavIyGvuRc0yN96wklIAOyV4USOQSR5iHsNg0zOrY7fN94Xzs
         HUq1vk6HISNEvnRqNd2WQYssIPXPe8MpmAyPH8Q4/l8qvWJbbZsZ4bFsOQ/JT5ef7R0y
         wQ6Q/BU9ARXHcFgmVMdQJ+Xb92PbO00jR/7XTyQH5HwMhJw28CwFB1NNyN8Hw/93GqBs
         nt4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407302; x=1798012102;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AHuIsTiN3ghxBMqPf5aDOURlSeV6tdUZe5YEgtcxBqA=;
        b=HyTp3NJEBxZf8ThqO/NvV8gJlXojJLAibf4xiryo1TQ3onEzU1mQ/tj88uVEPDqWSI
         tj3zGc9S7GqYxrgg/LhqHTvMGDWNDGTmtg92JtgEfFxO6zhWL33dT9pMxRpUfW+be6Z8
         5cgNH2Jv9XZICXAYG/yCUPD7CP5ouWLKyEN4dZpSXSiIqE3GlplA28D5JuGvtfclHtOI
         QxrRzaWn55LS6ZqLb+Pf6mrS/vVQrj49wTGuYoBzRUoql+8R4Rwnkhv3VdW9q6/e/SHl
         pbn4aL9xIAXh473/tRDVpPZWAbvQlawc1IVA9lytMH603uyvLZ1eXFivBlP9rqsn5hZ8
         CT5Q==
X-Forwarded-Encrypted: i=1; AL+hErH/K0UWsOf/dETP8s3qzol9X3bu3Ys2yO5skyV9N8v4TPenXZEs3vXY91jvXULtjE4MJI+f5fHtPdVn@vger.kernel.org
X-Gm-Message-State: AB4q+uHXGNvz8GwuLmuL4jOxBJ5UVPHzH7kKmDua+gK8zSk+yGW1XGwW
	ztnmaeTOIZfuZj8yp3PZG17oicrxINZtVbyy2Wy5xn43GkcCeXM/GvlacMMaHi6kg44gFLTglym
	fYwaW4uVthKZfXJT2yNSk0H6Z2pwqx1V6X9f5pgIBDWxk3iYD8LpidI8IQ58Pf4IM
X-Gm-Gg: AZFdTZdGU915soO04XKatkt0facBIm+CjDN/m7CA/Kx8slGZv+GKypNlPAc0StOHg2t
	a6uffs1ze/mUn5SNWKRbeTbM6tiOG0KPaZs4mLssoKrF6YYcao9XENyo3yNvwrj7WuDtVt/gPwJ
	u4yBtSNvw2nqrdzwFziwXJWmZB1lRn/9JPU4PD8JNik/fgTLXklGBmyVSu+pV9wGB7ENvByrjNP
	Az2fh5a3L0DHbuEH6VBNzWZX1agVWSkf9cuLTNafsOIRZ5klJIp0yqltsOSJCzdB0Kv1QSH7Scd
	BJvXJEsp7Lk2CK5vNe0PZAS2jo3Z2c+6s2vEqDLJ2+LqBPyMQzJF9LyIoczTiOU2JQhsjBdAT+4
	yJRFxyXmZ1vqL8wadzvHmPTsz48jGMPsRWeBIucSUAm0AXlD07dlVs6iI3OJnTrpWxYJJAMwTVt
	7xCVR4bkaAb0eRuJxRzR9ocedW5tXO3G+19xsXP1e1GnQUGnVXlKpIo8Z245lUNRFONUxvF/wo/
	41h6w==
X-Received: by 2002:a17:90b:394b:b0:3b8:b407:300 with SMTP id 98e67ed59e1d1-3b946057994mr3231567a91.4.1797407301747;
        Tue, 15 Dec 2026 23:48:21 -0800 (PST)
X-Received: by 2002:a17:90b:394b:b0:3b8:b407:300 with SMTP id 98e67ed59e1d1-3b946057994mr3231541a91.4.1797407301254;
        Tue, 15 Dec 2026 23:48:21 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab763bdsm4410585b3a.56.2026.12.15.23.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:48:20 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: "Martin K . Petersen" <mkp@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org,
        devicetree@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH] scsi: ufs: dt-bindings: Add compatible for SA7255P UFS Host Controller
Date: Wed, 16 Dec 2026 13:18:09 +0530
Message-Id: <54889078481dba90f31a794aae19ef81b0fc813c.1797397676.git.ninad.naik@oss.qualcomm.com>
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
X-Proofpoint-GUID: VaeHto2OsdAGweoLO98y5m6lep8BsTve
X-Proofpoint-ORIG-GUID: VaeHto2OsdAGweoLO98y5m6lep8BsTve
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX4YojXClqEmnC
 Z7nyk7zxczUUabpCI6kHJckYlPI2mm7ddI3rTCozcB6iZuA+u+493ItW/tqG/WUmH8jPu+s1KyK
 RXrUb2argzJLPh8Cb2ZEB9l0KbqGObM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX4z0rjcLkiPAi
 GtC4EiKTq3h3hNa+4o/DwIZXsGZlxjyGL/lxbwfPMvOjw1MHnZNhIbNORHU6edrKfrWXzT9Xvp0
 9FwGf87dnfFK/wjl2ZzSxay0xlquhQd9CdSBHXJPc/BN+iKhn1Tg/pW0XsYiZh9qB7Sen2pElil
 4Cfe+iCsvcn+VkYoXwICOVKS1whU+gBm4kJ1HIrj2vw53fNVJ/I3ILNLG3OE4m6cQe8WR85HPX6
 B3WWU4W0aQd7k7+dRIeb1FKDtpaB9mW6ExY31ZftKnLwrdhNoX/JP74AUkVebfRTiwhIpdgCoRN
 AcTUG8sxYqKc7/0s8cR6qIQ6IVK/evyaNstOO6Grh4mq3B4yH4+m0FIoW+vKq3vPAewRxDRoJKv
 AE6l38aIBurz2o/hSxYcSlEghAvbVsdF7WVVcbojcML7OiomoMfn2f3THLBQHY/KMS+qldOisLN
 aoEj9snnjlNWbmwth7w==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b224246 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ld1VxiVWUvbaCiqNsT4A:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

From: Yadu M G <yadu.mg@oss.qualcomm.com>

SA7255P is the automotive variant of the Monaco SoC. Like SA8255P, its
platform firmware implements an SCMI server that manages UFS resources
such as the PHY, clocks, regulators and resets via the SCMI power
protocol. As a result, the OS-visible DT only describes the controller's
MMIO, interrupt, IOMMU and power-domain interfaces, making SA8255P the
appropriate fallback compatible.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
SA7255P is the GearVM variant of the Qualcomm Monaco automotive SoC,
where firmware manages the platform resources over SCMI.

The SA7255P device tree using this compatible is posted separately:
https://lore.kernel.org/r/20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com
---
 Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml b/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
index d87b2b1f1540..0044cf513ee7 100644
--- a/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
@@ -15,6 +15,7 @@ properties:
       - const: qcom,sa8255p-ufshc
       - items:
           - enum:
+              - qcom,sa7255p-ufshc
               - qcom,sa8787p-ufshc
               - qcom,sa8797p-ufshc
           - const: qcom,sa8255p-ufshc

base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
-- 
2.34.1

