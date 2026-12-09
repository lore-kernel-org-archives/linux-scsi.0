Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799854;
	b=03q4P61p4X8HjHhJ93PP023L6u4MKipiCTejE7FTuu9QxVbkoBMjnlA1ZLasjIc1CyZT
	 fm4FQqCfCqZiLcd1hD7ft7rsvOaC1o6SiAdnUr5L6dCNqhpXiGHt8wUb7cvWscpBF6FRB
	 2T5FjuUrrLneP5YBBegSGAjoccRra0KSNtV8MCW6a48r7LQe0NgTYRpdkemdII2lN0cGF
	 KlJP8/7HgRRufJ86festEpFnvin5imo1w8VvD2I/9LiNPzCN94MiOHzTbT3lvEzis28UT
	 MZ4ZurcOfANav5kUrUaJRZDUyqDbhh/6iokfHgtsk7bKHrNAte9+pVs5stad69Jy7ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
	b=CFBwFk8PPQkyN3fC/u12kS+vl5MmV8CPkwxHI+9ovYx09sFKbfJd9Pe8PLYMWhCtifon
	 MTOwPjgi+2IaZh6wEqu+/x4CZfhELu7saickLB1X9D0ss+SkNCkgYD2poKzGYCW5xoAWz
	 u+asMghiA85rkSD2I+HKwsLADORlsNsl4iypNLcma7CRpvzgCQfoazV7a3kIXiQiMVY7g
	 hokhdZv2tHzsY/6YVQvbkHegmzn7xPlyeH4cm21oduy7YzGGCOAF9VQgoyVW7Em2Pn7j4
	 i6cDSka/+llklKaRdBUyiTz0SF3TlAUYekPKVQzs7XCN9n8duIt4kym+mADGK0qRGjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=koVXc0fG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ev8Uef0d;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE3B606A31D
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 07:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDE3B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=koVXc0fG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ev8Uef0d
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94H73t2796139
	for <linux-scsi@vger.kernel.org>; Wed, 9 Dec 2026 07:04:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=; b=koVXc0fGGwk4OokK
	MAcnD5oOT6OHzWs1kj0jWmrQbHDgkiFqnyCjcckdfNw33lIdzOB+CiVDXHQGs9wy
	g2SDqXyKsFa1F+yf/b8X+l/qiTwt0FZpjVZ4wcCsqb6nz6VRwgyyMjXikOA6OXyG
	dhbm5/tV0GuzwELyXVDazyO0nMotcNzS8M481uXMua7FQ2sCS0Z7GRjAe26UlhQK
	Rw/1EOmX0+CxLlnFslpXMyt4aGaRKMV34KweomDNeMpwSBcmSjbs2louywT1Vzh0
	A5Ghyyi70VkAZ8w/4MW9C2MClyaVmrHgllkOj2LcbpgxG8AIm5+wBHINm/diB+J+
	FcrKHw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv2cpe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 09 Dec 2026 07:04:13 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso542720c88.1
        for <linux-scsi@vger.kernel.org>; Tue, 08 Dec 2026 23:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799853; x=1797404653; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
        b=ev8Uef0drXMCYHq5ZI6hCCRuO+1CuGO0so2zIaQYIXtxJbQQ82Fy3tCFTIXw/dOx/H
         uyycqV/btP2tNa/djrXaJc1KEnO0NvMdwJsbdYDbqJ6WEvPGuLeB6ok60F+vrNmtIlkD
         LppNOC+t7B2nlNXXWKTDqgy35guzGPKQweTzIjejrDuoaEPFxNWV3mUORVZ9TWR49wq7
         gD3DI499uD+hm2TvCmQJ2Ayr8XkWAdxpXMtKEBjyJh/0uvPyl0slTvkbiJxdlaiwS4WI
         1eP1M+2aPT37qcruYetPszWpOsNP66dJ8Uuc+qtsb/XKpmwsrfDakFzOlirW2Al868vb
         2ORg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799853; x=1797404653;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
        b=jLM51mGLH27GxYzT4UQjselNLp38XqyY619UddIcU74wG3z2EiAPNZf555+DSKliMh
         OWDumKLvAFopsjWZJVb+V5jlIci7zu0BzBrcNwXYN5wgNsOX4s4LCjyot51yreBScMaq
         5s4Ee/uiWmN4C0qHnRL3sI0PsP8hZxTM8YH9qiYaf7j/x8x8to/LHYBiGm7ZgyoqO2g3
         rm7obOqY311eANH78cCvKmr5H2eWgYWWcVydLPsjScfYRJkf4bYI+ncWiuHwfDdvtaIo
         OgXyl7ju65Pn9tT4hHwBjXJDqqVShkVt+HYwN0V0bEkBtBucV8QawW2nLwIHePDBIGrC
         CiPA==
X-Forwarded-Encrypted: i=1; AL+hErFmeDEDjTwJ7+4I/G3eg/0eQKBwMgVw+DO4oD5Q6Jtx9U0L4fnhKm1vYugIpTBjvOCasu8nJopyWrgk@vger.kernel.org
X-Gm-Message-State: APuU4Z9FKgapN5kJg5I4BNECyvK13HyevXKzPdopeGiMPHuC6zZ31sEM
	R0b93B85zD/FF69HMHxAJMYVu8yj3KpPvrqO8eYfHY7CguNYXZoBzxr8M+XOJNpEHswiWTec04W
	Fejvk3hogVsUCkzTW81otMDYkuoyKtdN5Vj2Mn0znnaHfXK83y1vhObKnNv8txkBI
X-Gm-Gg: AZFdTZcZAxamZzR7JfIAkq5iO4bAsw/K1bSqfQEOs0t+hxmWeXPFfWFckmnPxLMxoMI
	nCd1bE0SojfFTfXJjpgghgEq8XT57iywqCTLcpDF39r5viw2B+o9dyh9ngX4KhhsG1Vnrg6Pwgf
	GRMPCpSX5GvuEujln2WqjdENhYyMsTQuw/udjrOO130GSWcM1l+IHf3AJMM+oTitSOdysR0v1qC
	gc2dF1DZi8tBOqZyvWVleQ2gN6BjBuE55QLV+G+JTvYePkTHWr5rH/L3FzY5hcnocOdILRUev9R
	0wRV+ZMC+mv39qucFNEVhTf2YichmG/HUOG8ghF3SwMH9lZXkOYxuMkiugPLAJZoyNCF0Qvayo2
	YiSiz/RT2BvhSyCao4pQyxR7YQnI53Ba7ottyaEk54ZbNuZvXIpEvb/Kyz0KH30OkVOsjK8hBPU
	XLsDmtvPdPbA==
X-Received: by 2002:a05:7023:a5b:20b0:1b4:caae:3324 with SMTP id a92af1059eb24-1b5fe84a71fmr1376607c88.21.1796799852304;
        Tue, 08 Dec 2026 23:04:12 -0800 (PST)
X-Received: by 2002:a05:7023:a5b:20b0:1b4:caae:3324 with SMTP id a92af1059eb24-1b5fe84a71fmr1376583c88.21.1796799851812;
        Tue, 08 Dec 2026 23:04:11 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm4812425c88.1.2026.12.08.23.04.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:04:11 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 12:33:44 +0530
Subject: [PATCH v3 2/3] arm64: dts: qcom: hamoa: Add opp-level for UFS gear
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
Message-Id: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-2-8811e1b91326@oss.qualcomm.com>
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
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: 6hPZGx8UddhhR4kkNL53bGRQDUWkapNc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfXykdXC7JKuK0M
 F3Ye+na9qtSF3Rh5Yuch09SPV7J7FQeA3b7k7xtlyX34u/7ERLMSamoURdiPLgCl2qijMSoVXLL
 t5lymrCIbWycZ+oWtpHvHNqnMemOkkQJK2s2cSVOlpXZI6S9NZvsNHzT2B7Gd5Z8uZ6IobRwAK2
 N9biwRiJl9SF3N3Soa+uwNmxyIotlD/fdbA8E10W200V3uYhrFFHUtfb3+2bmtrMaJArOiT0ezM
 dvLf6rybmM0Pel6YATRLbRAkM1s2oDgTtN+hESM1oWifDkCnJ+uEIyI0D1ijtlQaXkpmIrZMtFv
 d9xycxfLYaU5GZw4ZIhJb/q4taT2ZKc0u8SKwxnQ8AYl7aH+M0DU6zMb+mJGHjlvVEgdKarQKLc
 OwrQBpdsrjbJ0Ebc4PT65hFQ38Kj7Zfz1t5FSM4xOG0syptyy8R5BP7qSvatH4dJVG2pC2J/VMN
 pWfIR/tLbpp7sNEiT7Q==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b18fd6d cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=IWAy4dvJcaJ83IugCMUA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-ORIG-GUID: 6hPZGx8UddhhR4kkNL53bGRQDUWkapNc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX+jeFcix1Am1m
 gL/LfUxyQLVYhk0jFjFfT6y/FLg8grm5Jvr2T8BUoyoIUFIK1nTLkLyvHr8as9b6GsmaQtwQHMz
 Yn+5W6TB+Mt4J91RA9OeAbt8cOUblUY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090024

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

