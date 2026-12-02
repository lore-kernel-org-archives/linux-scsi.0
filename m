Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199322;
	b=p2Tp5YA7mWifMFoOLo00GC+V6s1eh1hAsKRbqTvkNW1CA+xcR5T1lrYXVlYkv/KgwBQ0
	 mU1KB6yxqoin3PqOuBh6BfuJAx/c7/wh1zhmhYNOkwMHZXJ0vxqYUTcLSTZ3/83Te6i7q
	 FZuBSJdKgLHe04cweqRnZUxTPhYl+toYt3QIeUf3eJV7Kj3icwRdlyt/8MFdt9uAtM5C9
	 IgtbongRKQn0YMcNn/S9Ej9dDzFIyjbALpImRq8tjyIldNIm4zEEjWy/MRqDQoeWlFKAv
	 6S04Vv9fh+HKrtDlYDT1JJ7hUvYOHcV8RFJz/5K25v+qvvb6Nx5yIrdcMj9f5XvlXbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199322;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
	b=Zv+asIHRYh8cvec4Ka5B2DYk4gwueiG1RBAEuOjyAh3XlIvH7GtQvWtYeviJeazFBJb3
	 JYJf62Q/GL1PPAvura/e/betr6rj7wEMLe58Wf48altHjxA1IGpqYe8o7pQfTCGFjBzjo
	 FyFl4uYUB72p2o3RLH6qSGunLKjIb0y5HTyZPE/PaQLfe/nCH6wcaCeaDWStxYJmfJXyi
	 dnOPTTzJFoSJJ0gMTq5jJh8I8+yZ0JfBxYE+hVCUF3Ihvjxw8ztPs2BY2vgADAiwqfDgx
	 bFPJmPPd3fTNL1YmyGp1YEMvMZvnHsr/0gpr3uQa9bdxHfrq/b89IG8sBn+FSxZlpkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nw6pers2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DWBaT+Ol;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF59606A32A
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 08:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DF59606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nw6pers2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DWBaT+Ol
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pFKF019058
	for <linux-scsi@vger.kernel.org>; Wed, 2 Dec 2026 08:15:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=; b=nw6pers2fbBRmJ69
	LtV5HfX9miH6nmHWum5yPGRJoeSLC6swPsyqcpqd1To46AzWIFvPTaZlVCMetW82
	Xr4dTgNLcKT5iwoQnoF5YNNhq25xE5gi6b0dGgglxnbfABvaElXNYckHtLG8XgBI
	0yPA7+nJ32FTXnkthijdwaN2EowdIX/2HM87gU5Y2ejkYRW8jpVT7DVqlBsE7kki
	0Rfbgs24n+gJzb22p111pNHHQfr/Jt6wm3Yfj/zB0WD5veL7RnQaBtxdv7CLG/pl
	MnEWl0Gp/XSCsu6X5wbS5RrMqUJAvwsnsOhjzTF6c1IsE+9lD803jAeci0ifuWYM
	t7nsAw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0afna-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 08:15:20 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b56c696405so6627402c88.1
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 00:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796199320; x=1796804120; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
        b=DWBaT+OlWL+XaHIBB1i3RbnPC8+oZyQNKnv1IayAT6spOFMYfmDPXzYcjnfm6/heAn
         Z4Ri1CH1uCNgdWr0H9Dx4Dp40uiPupLQ2ypKiAOky0sYuQujd94pjn4OzerbnzDaYeQj
         MuB7HBqLLKseaaZdFtkWvpDC6OmwKoSo7AtdpR5TlxkelkKNdDslkaoalQe2d5UkPXeR
         MRjSTuoWaqG6wYU0UCDNMSBQpDXkpb4ZjYLkS45ajQk9Do+qbchCbsW7DkLIFS87thG+
         vxV8RdxHuvqaeRh+OGE9VfovHT6CxgToEVoD6q6UvYP7jutub97qGgdMKVnxFq+YXoPm
         NoUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199320; x=1796804120;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
        b=WrgIm/5LTytFgNON0pniT5FmtFLAzuaYRX3emHnqdUUxhRGCn9UIim1+pBiJ1FP7t/
         Xpu5fnFzm7AUjOfh6oKaq5zA1ctJPMzsaou+hItejG71gaJOMioKrGdfMHh4bPr284wI
         fGgvPW8W3njk857WoEEszMT4RRjX603/E/6usSMC8FkD8xxpLTkN/46dy+o9w8gOlGWX
         +erllhHFJGWju0FEvZuzK5hK1GEY5q5lBaKLAuFk6lBut+1DVT9748wFdMvuNbaP2IxC
         Yp0/w4AwiEPFWXas0etl0PJDoSMBKByD7A4pQiNi4bsww8NB5w0jBuyx4g+pYeUu16Kt
         BGyg==
X-Forwarded-Encrypted: i=1; AL+hErHAwCasBBJediHJPQjqExSyHTVc+C2w8k7Pd70kDqUC9kSvm8ha8F6vHGN3gb3Cm76fm5lOJ56X95tx@vger.kernel.org
X-Gm-Message-State: APuU4Z+EfOXVsGw1I3Am3cqUZFfZs3zUAfQhqW9piKzxONk956macw/S
	JIVxBUa9EAkS/u4s07q1Upp1G57nA7uQXdIaoPZ67J6H43AJ2EpBs0Ujw92us8o9ciIJk3OMtQW
	W8IVhtfRD+6GS4rCXSL5ho69ZTP33ifiFSA4EmQt2vzcwoYoz0VwESpYUv9Gs/Iyh
X-Gm-Gg: AZFdTZcg5jc8etQb771xgknAqTm5nsQ9xwflfmfUwkJZEHhK/lDa7ow+uk//fpzBnwi
	qiUNMdeDUdVL9U1r25cLS3kVeq1IT1qWD8TFyV6LNQ0SUxWqw6ub7OTwfeAgKBfV2OY3hk9KyM/
	f7SQ2lQnMfZw4NWyitkz5WWF1+wa/PNVMgFc2Osif4M7M/TsvkRSL00Y6PHr4LNule3vVKdMBri
	33WlkpO3EdpXxFl8gqS2/pWMCw0Jn6AcVQigBXbDjhCfm6iPVr38RHIQ8gLppLuOGmjwLgJH1QS
	6tbsEo/AihVx+PBUyTej+ouYOm1Em73kQmXWOUbu4DDnK2IVzpjJ9zOO/IwNBIK4WBtJWcAdKB5
	ftpwrSHrwfO08HsGQE7f7QVldS0j9eygpSNnT3RtQZ5F0FvLFtPKbuzvEuzvM0ewOncvGFDceTF
	eVMWCXkwtJ6g==
X-Received: by 2002:a05:701a:cccd:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b5568234c2mr38548439c88.1.1796199319762;
        Wed, 02 Dec 2026 00:15:19 -0800 (PST)
X-Received: by 2002:a05:701a:cccd:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b5568234c2mr38548405c88.1.1796199319139;
        Wed, 02 Dec 2026 00:15:19 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm88145403c88.4.2026.12.02.00.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:15:18 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 13:44:59 +0530
Subject: [PATCH v2 2/3] arm64: dts: qcom: hamoa: Add opp-level for UFS gear
 speed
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
Message-Id: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-2-e2fe4cbce19d@oss.qualcomm.com>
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
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfXwghCzYflPYi7
 YFPsdUfbyxMrbIMrjSekb8JnZQ+PH2NZ/y7i33kLPOaaB4YFG4mvjOg2E1Otw6gCVCF8U7gNXv2
 EfO5u/sPTDyBSMbiOOx/Zl3smTCQsYIi7qlu+e5789gpv7sO8e50WXkjgcBQsM3bNvWtxgXKCSi
 fBX2jAvnJrq7giRukPyyTuhgjSbNjFqotOFrO8INSGs8xDIJ01dYHruTXDSIeMaarM3rPSCpqlw
 r9rorgqgEws2IfSm811zqowyfd6cH+bSzCbrIX0IielHxQDug4Ji3MHzxjs5I4cZpbuQJEXn//y
 pWV1OiApeBANV2XafH2Fy2qFxQdlBeJnwbnZQUwBmJskC7DXosFAR3Gw7ciMvK11KEi+LxFzTst
 vNm0lXvakKi/RvUI7hg0d9exgeUtiKF1QHwOIE+fPskk3HuLEAhuTAfsk7buLplsqEXE7fTr2hP
 wqFqICVXbGw/yi9N0TA==
X-Proofpoint-GUID: W-lVjM9SnVJIw86FtXDOvM7P9QA0hlZS
X-Proofpoint-ORIG-GUID: W-lVjM9SnVJIw86FtXDOvM7P9QA0hlZS
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fd398 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=IWAy4dvJcaJ83IugCMUA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfXwvXpGnI3W1vO
 Ch9ag+dZafugEb/v0g47oC3FAWOu0hJY9APwlaDMC+9vdUnzUcO5quZWaVdtJomb8acXAAF7XMT
 KxQbDTrbA6inQNtOys3IlAB5Pls3zZg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020032

Assign the appropriate UFS HS gear speed levels to each OPP frequency
entry in the device tree, enabling proper per-frequency gear
scaling (G1 at 75MHz, G3 at 150MHz, G5 at 300MHz).

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Nitin Rawat <nitin.rawat@oss.qualcomm.com>
Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 443c1a5c212d..71c8a428de51 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -3946,6 +3946,7 @@ opp-75000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>;
+					opp-level = <1>; /* HS-G1 */
 					required-opps = <&rpmhpd_opp_low_svs>;
 				};
 
@@ -3958,6 +3959,7 @@ opp-150000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>;
+					opp-level = <3>; /* HS-G3 */
 					required-opps = <&rpmhpd_opp_svs>;
 				};
 
@@ -3970,6 +3972,7 @@ opp-300000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>;
+					opp-level = <5>; /* HS-G5 */
 					required-opps = <&rpmhpd_opp_nom>;
 				};
 			};

-- 
2.43.0

