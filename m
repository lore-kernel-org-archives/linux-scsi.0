Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843901;
	b=dMqtwLmDSZzVPq8k6LFWkUCNhmhPVVYMHDyiqfF7aSZTV8UgcaHE/l5YffuATrvRHLEj
	 ziHz7iXNmNwc6BoluAhMSWls2hwhivV2lAevEzWrf+iTk77UH27fFfs1vOWDgpSX56R9u
	 9PDTCZwwl881TGqTjiiEdQtoyh9nDCNEyjnyXUK/w4PJYEheqO8PQKP1ZrqU92JIEvTA6
	 GCD/ONRytSGacQA0WCeHE95yv4xcyLyyAZMYLsAJ9YrPqSXATnLcoKnB84b/NMdItwwH/
	 g46vOxzRQbk+yZveSaILNm6N6ORgCTvNvEePhGr7FlDZmAr8lFt5Cgl6oFklI3UCHbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=M/S0fi7C43WEDydiFhv2lAniYJJJQCChnn0EratSuAI=;
	b=qZw+kTiG5zCE7Q45AmgUzCoWmw9UMNONw+2cXp7lw7VGNR6HuVEMendoyGkGGFopaZe2
	 BOMzLgnvOAm9zhLfG+0QJwm3cbTG5DFEGEVTFVNseMainavyp8von/ZLHWBhiPUzwjZMl
	 VtecHCeH3rLMGLGljyePaK8oTr+K+2ZEg29P22eYftmTPQh6L3Hc17i0LuDclwPeTgWGQ
	 Nj3KWiuVQ7+s9eOc9pvIAAWu1QchvM4WR3skdDPULHsTegdBgk72OoM0P7Cct3RVgl1hI
	 VEBHxlmtO7qA20zQhFQcAFD0NvpW8oUxKGuEj/3HroG5NJJma6tGct7xHZsIQI2LOZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BqMfeus8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d9DNrgQA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB841606A688
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 19:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB841606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BqMfeus8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d9DNrgQA
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FsmFv724975
	for <linux-scsi@vger.kernel.org>; Wed, 9 Dec 2026 19:18:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=M/S0fi7C43WEDydiFhv2lAniYJJJQCChnn0
	EratSuAI=; b=BqMfeus8LXj5kJQ4VX6qmjETiAO79cKfdQlEaijVoj0yxFZsvKH
	8pDcdAkBT4MspKi0/NQj/+nSOs5Y8RUNbpAI3cIWWohidoaNgKCVlfPsjsU6rZZM
	4j0BpeN+FNA/JQ8I7ahwyot657TRikkChsd3bMsktHh4fGhctiT91l97FFjpXxiG
	oGOyByZgu8d4+jZN9sY+8wxCuwF8HxoNCr/mXf7DgFMW70bsotxF2GdglYy4yNEa
	Gq0Vi0GKXTz7JwcV7XmXZA0X2Ts+sfAuJHBT6DgjeIW+OUfsX2rHRYHKcohllTux
	Ry+HAIzrgAwvcYlFVN/gI0TdQZzRytSk9PQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591a83y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 09 Dec 2026 19:18:19 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1055606a91.1
        for <linux-scsi@vger.kernel.org>; Wed, 09 Dec 2026 11:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796843899; x=1797448699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M/S0fi7C43WEDydiFhv2lAniYJJJQCChnn0EratSuAI=;
        b=d9DNrgQAQjznHASClBEfMnpcF97FDsYdRG5xqoykER33bTGf1C9ANgNoBk4eENnwpc
         GqypXN8CfxoCrJZCm8lqC3SoMIf/AMkPZkJpMnQqCof4f++T9ON6xic4U2ztzMxbC9co
         JrK8lL9rNn2DcDlvDXzw0SExZ3jGB7/ubz5NCIApgmo216e6FMWwmoD1ZVgUFi+qPQto
         nas/QV/mqBvRaO8/SYOh9BExdbPtesrIPIWnMxkJCyB0stjoknrEbzLv7fQVAA2apO2/
         Q15v8aYAgVJrLXiiIgz4epeUqHby6Zm9DJSaqLA9+ZA/gnWtrrLYeDBQZMjNTKfR/Sfi
         APLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843899; x=1797448699;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M/S0fi7C43WEDydiFhv2lAniYJJJQCChnn0EratSuAI=;
        b=nxehqZEKmsdoU79iQ2QiREmoesL0bp9fd/fA/La1uhWPMpRLIbYXhbNaO84ZFJcW4x
         Cs7+tUOQHDjMNX1CDyo0BaAxCz1nnog5eTsU8QkbOWmPLFFuwCI0tylAW8sx4sSzW0gN
         qsCrlgjc9TH4iBYuHcaP9HJn4u+pe4MftrnFo7qKfQi5C1jqgJXL/yJJV9/NgBg4pCcg
         1LvqN4eIYbRSz+/8Yc/7WvehaEsefqUs2OXaA3XKPcwPunLYtVztSbJPjOcGJUqeoZuZ
         YOwMXZsDcsME1AsvxAu5ZIEVyHzOL0QlagW1JRlsIXNyBr8iBDgd6yFxQby/X4szvgu7
         k0lQ==
X-Forwarded-Encrypted: i=1; AL+hErELTJ8qPs5OtY1mrkP5dJB/DxQMGaUcV62dnPF2fN3eOOG6/0em1jvWjDgcrfmkONBOMMAKDKdpgq9q@vger.kernel.org
X-Gm-Message-State: AB4q+uFrfTDuzTVQyLMMx+Nc7MEKFpkyF27b0I8g0txIItgRaPO4Rq0W
	xuBaZHVgvaBVEM72bsdX0jeXmckLujyYDaHDR/tdyJkZMlD9WzmLfFx76Rzoy+JR6TP21ebasgH
	XcCP8tYxJpd4r+LkjjJIEv/J1BqLu1uL5hQmJwUqMWzMRRIA67UHwo+9FqfObd8r3
X-Gm-Gg: AZFdTZeZ3/+fLQ6/CadE+IAZ4Ep1/Ut7+zILRBgX3d4/29gVVAP/Nnv0fVh5AAfq3N/
	JiKd4drIAeAeWLhhXDh5kcSU9rgHy9HeIp3DoyjRaFvxpUNyFyhecVs25rDj6JE87Zq6lBSh+fD
	0eG8dxJVLnvxKoxu3VZxS4Bej5z9x8JaxNvCDuu+03QuvNApRo7NECwSLwp/DLyQH4KtFXE32MT
	YUJuic5XgO27pyUodq94NEJoHqmJnGktr7zUAEj7+INZ37HIeW0nFE5O63nZDh5rED6JYXhKgeM
	ai3H9x6mDk4Ut7H4P6fpQSDICoPA3vWl3UtAaftcYueYe4M1E4hyws9y9pMLTHOmO4Ue9kpUXS3
	Hpwf2OkXY8nGgGaDruQKnMOtUgaDji5YKL+Ygv36oGKa4H/uN8nUsCWyXJzGABWcNegFzBVRLEw
	X1BRe//loe13NR65EsiaObK7p9YPHEfIU4B4peUvD90y7MtGN92ZnqsuM=
X-Received: by 2002:a17:90b:2789:b0:3ac:bfa7:b079 with SMTP id 98e67ed59e1d1-3b86f39c68dmr3605155a91.7.1796843899100;
        Wed, 09 Dec 2026 11:18:19 -0800 (PST)
X-Received: by 2002:a17:90b:2789:b0:3ac:bfa7:b079 with SMTP id 98e67ed59e1d1-3b86f39c68dmr3605133a91.7.1796843898506;
        Wed, 09 Dec 2026 11:18:18 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d214ed9sm524387a91.5.2026.12.09.11.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:18 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v3] scsi: ufs: dt-bindings: Add compatible for Seca SA8787P UFS Host Controller
Date: Thu, 10 Dec 2026 00:48:12 +0530
Message-ID: <d661a40b986e72a675a5315a7adec299833dca49.1796843892.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-GUID: -dLGUXVCv4rcm2eeSHNy_N-MJI589XgM
X-Proofpoint-ORIG-GUID: -dLGUXVCv4rcm2eeSHNy_N-MJI589XgM
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b19a97b cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfX7GXfmJuvvvzr
 f6LNGUntdyp28WHcGs+1Px6rkqgW/qwGF8N4Xylleyj0GjD+tfN0hHVZIDYRTrGsFSiSd+3F8YS
 seAwZETjGENp5d/d4tjGoMww2V9ixMY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfX4CkpzXzAP10p
 vpTZtkR1bfcMj3CRIem+kPSSQVUnFHrafLWBkd9dpTrs4ou17AmjMTAPbslXHjjRAI33isvI4X/
 XYSMdt0z1QhF8NY4CC2sofd5Wdfqb8knbwDbgts17PFWSrR2U50owxFf7Hv3nqqFkQd8JPADiqZ
 t0br4n4hwvnVXd4RV2QhsNttBA9Jr5d25KX6I/7q6UWtt9buKSD7UT6nGhperAbGFOhEZ//uMGT
 B+r2e6AZklAu/quUuBgXEKllVkI+QRsofjJ45tcS134ZlEh6CWrisshkMR8atDZY26YhuxzEfFq
 vu8frBDvY3TciQrQ02i9wkJ9EyEoY1DB56+Pa+doRh2PBj2RfmR2c1vpJdDZXXYRFCVHZ/3p+bJ
 zHbrqGAED0UortF6X4zS6OJ18GKJy/NnAWjSExoXVd9yfpHJ71vz4+Sm+M4hbZZYiakpGxeMktn
 9RlZz0eLAOChiAsw7BA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090072

Document the UFS host controller on the Qualcomm Seca SoC when its
resources are managed by firmware. As on SA8255P, the platform firmware
implements an SCMI server that manages UFS resources such as the PHY,
clocks, regulators and resets via the SCMI power protocol. As a result,
the OS-visible DT only describes the controller's MMIO, interrupt, IOMMU
and power-domain interfaces, making SA8255P the appropriate fallback
compatible.

Like the other firmware-managed controllers on Seca, use the SA8787P
part number for this compatible, as done for Nord with SA8797P.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC. The Seca SoC and board device
trees using this compatible are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

That series still uses the old qcom,secaau-ufshc names; its v3,
which uses this compatible as documented here, follows from Bartosz.

Changes in v3:
- Use qcom,sa8787p-ufshc instead of qcom,secaau-ufshc: firmware-managed
  controllers use the SA8787P part number, as Nord does with SA8797P
  (Krzysztof, Bartosz)
- Reword the commit message and subject

Changes in v2:
- Fold the new compatible into an enum with the SA8797P entry
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)
- Rename to "SecaAU UFS Host Controller"; the Linux-managed
  qcom,seca-ufshc is documented separately by Bartosz:
  https://lore.kernel.org/r/20261127-seca-scsi-ufs-v1-1-4af7bb40c4aa@oss.qualcomm.com

v2: https://lore.kernel.org/r/2e02682435560e91d7e47ef5851054854e823249.1796217713.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/61136dcb5cde2c0cfe1b8f3a488e9edcf36043cf.1795517687.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml b/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
index 66d73e9025d6..d87b2b1f1540 100644
--- a/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
@@ -14,7 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-ufshc
       - items:
-          - const: qcom,sa8797p-ufshc
+          - enum:
+              - qcom,sa8787p-ufshc
+              - qcom,sa8797p-ufshc
           - const: qcom,sa8255p-ufshc
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

