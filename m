Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217723;
	b=CZDKli7ccn/rgkyb5euLQ5DnFnv7pAbHkpUMT5lp0NfgU1IJ+E5cv8ZTvMQ/0Ys7G0MG
	 vOQ7R7sLPEnvYRPySNc5cZIU/5YuXD8sTJS7XXdV3IrX8WSCuoPL5Wq/mnp/Uw0bOo42e
	 MAOFuH9rbIEOawlfQvxL81c6BLvKso5JPh9f9/dxn8pmZCnVPHzTFMAjhtVkIS7oJNLZQ
	 XkJ1wDoAySSTcXgZdiXXAgec/KQLuqIYm51sB4LM0IbundmTN09+ZnTfcBhwuTmqPGkx2
	 09Dq0CJWhC8ibdUsGCZnnMoKo44Yi7SQle0f3OfNKW/ApHyqIZ58ZgLrlS1ix+3I8Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217723;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KGYnBZddepBWp3LR2WEj6HcqHKrqeL20s8RcG4RozVc=;
	b=pwDytyAzulnk3Yibtbux5ZZa7LdVn4o5F5GgvmhNWEXHRff8XY7DpKzlP2fwEV3JsDgC
	 wxos4uW/g6lPRVHqyUFOFFgkfwjJI1hoKKOmhp0JWA1QdfPvrGsFlXTt7bHZffOyggVjb
	 /G8X4+jcVAG0Xi2UFSlp9F/ExQ0wo54ScMZWHOfHa/YZDUIZoYjwQZjw6LzlA5M800Suq
	 HSqRfd+xK4N8nFU9G0vLaNI65vxZhSuVtJoR9Q1r+c/qp1MwaOgB4TK1cDcGzPUALdy0k
	 Afcu2iRcEsCXtPZiNGHCAIe5MvhjK+0R6BvOUqlbtxPYdodIah2Ey3ktSeqE0rywRTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ivJmVK4c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ayv4QHZw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C5D606A322
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 13:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41C5D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ivJmVK4c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ayv4QHZw
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B2dwG848589
	for <linux-scsi@vger.kernel.org>; Wed, 2 Dec 2026 13:22:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=KGYnBZddepBWp3LR2WEj6HcqHKrqeL20s8R
	cG4RozVc=; b=ivJmVK4cmBUJQC6VTEqZD0kfwcwGebrZH5A79iFEpAvO39ub7wM
	EpkvRU69ICOGqArkAtFmJubTt8qc4JG9jnx+sQeypAtrA0lE2+gAti/+xthcIuOF
	HK8BQRQeKXscJ2jXj/URYGTzIacymxQBhC3Jmzz5lpDJnUDYuynVXdqe0wLE/peh
	uduhMZNG65wnkqcpQ93hU4MSnyKFH+MB0mrT4KLNx89jCp6Urj7iezoEXPhaQEa2
	1/OCVstQ1QRNZ8dTxl0MNKmEDMKfWDHuJhiedHq+jd5Z3289GT2TZNGyS7HdvI2s
	G5fEecJAB8KkfvOXTLhsNX84/gv2XHuJMwg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj430fx7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 13:22:01 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-16bc6f3fdb1so9487541c88.0
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 05:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796217721; x=1796822521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KGYnBZddepBWp3LR2WEj6HcqHKrqeL20s8RcG4RozVc=;
        b=Ayv4QHZw7qnRCsiC8o3SLJTXSappsfjg+sTDvcY7NPg8Vbt9Yap8nC2FVqHMB8V9zK
         8rE5egw8buqPYpggQ6ih4PyVM3EJi6bfWNeEW2+nRLoJG5GyVLlTs1gTTiQqWQAN9noa
         LZdO68x5VApFi4+YtEYIif2tDg2GOu3bQACJsb5kJsyTx7ewsJOMeAjkE+wEGv0oQoHT
         PuhhEfxOkkDukN8NZ4w5O5HZpjrbSvOswMF6FErOrNjMzLu5Kg0kzem75zJJqA5R1VzC
         KxFDGekisIXRUcJspxTd+PLPagyltshpd7GHN2j8eptTqG+cWhDS1YGfSwoH4dBxMBrI
         bPAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217721; x=1796822521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KGYnBZddepBWp3LR2WEj6HcqHKrqeL20s8RcG4RozVc=;
        b=uCmU9afPMEfCEPGSrHcPPV3h2bsrrUPl2vbqJZk62ggq1ZqG0Axf5cvKZ6HiNnn+jy
         e1J7/04aDfsNIuqh1fA/m4S7KO6CdJACLJYcDEc1VgPoAxyeFOv2JgTcItbuvRCyIVdS
         Jx8V5GPVNw7Bc+VbrelCMr+4eFBMD7zw1Y0/LKKa+813mTHXvo1nYhiFwu8fFmTjP7Pj
         IL39e1kERM3FrDBlLr4u+gxXUxtnDu6mEKt7GbhK/lfbL95TcrVWlhcVu0uSjfimJr/+
         YPK4mbjvEce2AohSFFNtoZ6JRLmqItn22ylZ3C9j3JSYnjdcUTxts7qZCK/lteHSYl5N
         Ggfg==
X-Forwarded-Encrypted: i=1; AL+hErH80G4HJicgTL8duQmSzPD+0kVu9JXIYOBvhoJEicP5iweHUBew2qV3sjcK9aZDIO1lAkVtRLX2AsTt@vger.kernel.org
X-Gm-Message-State: APuU4Z/gibNeAWWC914Hq7qLYQpo9IfM4poshkoUG+PuWvmzbMqEmeBs
	ez6oVF8eDfrIYD2vf8e1PS87Hr8QMDDW9AA1w/zeEoYzD6wm3Ay+lYPM6/rFMFgp/gCCb5FUPS1
	jgTe8ZiqJZxvTAdki7NKI/qj7q4RGHBEJdbFpa6jr4Z5phjTOpeEhRgALWVndkD5w
X-Gm-Gg: AZFdTZf5Ridu/6QodrLCUAvYME49XS7qBoecSm+e4+AAymUOqOreJNXSWlRhRAOj2+n
	mq/YDdVRjU8xqsg4FHYnj6NPpO3DV9ww993WD9V6QRqVCAEfcoUNRBsRKsJVt2pO0T1HKP9oqCD
	jdsK+s97Dut2G/6s7iduJFLSDhwzEmVInRN0ISlvgCAFOmehr6k/vRiE9ycOrfhRmpiAGjPIgEp
	jK14bNwCeQo7pXVQDQJXx/rQDIGXBCvnBv0P0/mjaaMVA+WZ6thc96312JovhsjGM6yyVrYEuyg
	mk1gdMKoymUnIcQr2YrG2kE39sevqjjK3tf7RRf9tti90pebDtsls/uaIFSna0vmaoXjcnjgoFY
	uXxK2/esVP+MzXqwKtx7TuwnMgjVmd/8FFsSH0QKR5QkCuhY83ELNsKfQJS8buAAIweD2E9PPiY
	vcvhc9nF8FtWeheEjvLnfFeagy7SWz6vpA7o23vCr0cD/a3XC/VSIzH3K/
X-Received: by 2002:a05:7022:458a:b0:1b5:c7e9:9510 with SMTP id a92af1059eb24-1b5c7e9962dmr1959649c88.22.1796217720640;
        Wed, 02 Dec 2026 05:22:00 -0800 (PST)
X-Received: by 2002:a05:7022:458a:b0:1b5:c7e9:9510 with SMTP id a92af1059eb24-1b5c7e9962dmr1959616c88.22.1796217720048;
        Wed, 02 Dec 2026 05:22:00 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm90392041c88.15.2026.12.02.05.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:21:59 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2] scsi: ufs: dt-bindings: Add compatible for SecaAU UFS Host Controller
Date: Wed,  2 Dec 2026 18:51:53 +0530
Message-ID: <2e02682435560e91d7e47ef5851054854e823249.1796217713.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfX/hBZMmYys0N6
 EE6UT+lagKe7Noqw8rP04/hXSxHkERsuFXD+teUJsHIt3aGcsRke9mFxcZ4IJmFqB4HmRmhnyn8
 beIfruMTA75YHiEw16MBE45SqfDENy8MlhppjhoXHowKTLXNiWFf/sXoLp0muQSK1/ncLimmtRj
 SXSu1IbSeI4ECesWHcPaGTdXoGsktG8YbJTr8i0lEzb+byuU6B4v7Ieu5iQtHJKei5b4J+tTSHm
 bYRv1ixNER0VVnoUKaKFhaS8keIjQ+YJH83NNY+22LhCDDm3AGxda9yYkzvJ+B6j+TMalk9a41k
 7OL3OHT9INxwnyjMeSEA3XU1QjDo3+EuKSx+WXguFmAUiAy2IhIc0oBZOxdd8OO8/0NBrEVgyPx
 6WDSr+TyybyROzCJarbORSXSvUgP0n8jST0AICi5YegabbJ+TAilBRqRXpXCYpNhC7qMMd1muGU
 Z9UgFGebOorch3ooRaQ==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b101b79 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfX+LKKRy6vRIXt
 FB92EEFcf9VRxJEDjUKNf9diDh9yXnvIpPRkTCW4IWsMK5UvuafzVNXdI7mCyCTmvh1zvSyqNoI
 cQM3nQbH5Xn5dIhdIRoh7FE11D3DaOs=
X-Proofpoint-GUID: 3bz1jE_tJ1TrhpKO59NlkgBLol_MWrIw
X-Proofpoint-ORIG-GUID: 3bz1jE_tJ1TrhpKO59NlkgBLol_MWrIw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020053

Seca's platform firmware implements an SCMI server that manages UFS
resources such as the PHY, clocks, regulators and resets via the SCMI
power protocol, like SA8255P. As a result, the OS-visible DT only
describes the controller's MMIO, interrupt, IOMMU and power-domain
interfaces, making SA8255P the appropriate fallback compatible.

On the Seca automotive (SecaAU) variant this controller is managed by
firmware over SCMI, so it uses the qcom,secaau- prefix. Blocks managed
by Linux on Seca use the qcom,seca- prefix.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using this compatible will be posted
separately, once the bindings are in place.

Changes in v2:
- Fold the new compatible into an enum with the SA8797P entry
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)
- Rename to "SecaAU UFS Host Controller"; the Linux-managed
  qcom,seca-ufshc is documented separately by Bartosz:
  https://lore.kernel.org/r/20261127-seca-scsi-ufs-v1-1-4af7bb40c4aa@oss.qualcomm.com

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
index 66d73e9025d6..499429ec1f25 100644
--- a/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
@@ -14,7 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-ufshc
       - items:
-          - const: qcom,sa8797p-ufshc
+          - enum:
+              - qcom,sa8797p-ufshc
+              - qcom,secaau-ufshc
           - const: qcom,sa8255p-ufshc
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

