Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799859;
	b=L6580UW6Sr72cnO5gkpg3enLpV90XdEt0juM1AXfsG1YRky2ITYOS5VQwaSs7iwjbyRE
	 T/aij15vjQHSt5u+a/cDwT6Q01Mt+op28/28uegzr7kCz0VsHJIOiGV5qNgGxXvOLhEXl
	 BkrZjijR3afvm9mtC4Ci7E77wTl0PpTqwH2oRfqYhJpUwcdEfhhMGa+OuvDQWg3yViK1H
	 7yXUDC034s6x1ApW1gMZ4+j2GBP25DyHajRFDFeX7RNqSSDNfkzEmq9ODKSr4eLWO+lrp
	 X+iJJjKlp5mcumIvYddOcPwlT2BLAvZqJYyKXmRp15vwqdUvTHbkJ21kgfP8+8hmupQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799859;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
	b=iNzgWmUTNE2vHjjLsM0+YEc6wvJy4FXCZC+jyQntZS17yA1w7nxD/9selj7h2rvDdthh
	 5RVuN2s+6zbnH1ENDn2rAK/KP90SIRh/6CBQbfxVaWvJ5NHO8aK62Rb5vd1IslCGTqkSP
	 1wuwReZkqp5wPafMPOTaSUg6E8MJQm64UwdYUuo82UxTznm8DpXPHpOrLjPw5Q/P5E8cU
	 4LDsZX16cgxYHmWtF/kRc+5Hz5tEeGrkdhygJwoAiBW9y5xRBokhkUU4KJ1pYjh7UcE9h
	 Nd5ra4iq6679DDdnRX4gl3lrUkdv0OfoPqGwP7jrPbRQYPPDQURHyOG1PQS0D3uARzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eQ20i3dx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPg4DZqz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8132F606A33A
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 07:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8132F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eQ20i3dx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPg4DZqz
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94StnE3769728
	for <linux-scsi@vger.kernel.org>; Wed, 9 Dec 2026 07:04:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=; b=eQ20i3dxLhcKHMZk
	dMUDO4Nq7QkPmZCyGMT0dbZgLdXQjTc3JZu2YCn4ePiA36GfDEOrkvIQ+XfUie2Q
	t6vOMAumIWwGe0shx+deWH2MEPR+tQBcQDv8GeyRbkPw+eJEGDi2NI8vfe6SQqtN
	Xl/DZK6PUe3f4AL6Q2pZmr27c8061Cwc80XkpKpFPzgUVJfKNiwKDiruam4r2Ybb
	mBLh6TzAAspxBc1kloEvSwwgN5RwEAZbtRaFR6NWqf7wDLGgTStgx1fTBdVXui5H
	X2joc2+dbMm2HXtHFafg1xF0bkRhouCnbSoEXNqxu4VFNsdkuyhv4r+xQSEucrZ0
	WyAYIw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresa4g8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 09 Dec 2026 07:04:17 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5fdc87a66so1454943c88.1
        for <linux-scsi@vger.kernel.org>; Tue, 08 Dec 2026 23:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799857; x=1797404657; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
        b=kPg4DZqzWM+7MUQOIcowvzKrbNgeYOwcZtzKfoOCs1bqKwRK9N2vCgWTqYQIQDb0Ud
         AIFbT3A8siNpMq17bONX1+IHtxB10d1puy1W5XFUqO+9w3BT4tbMPJl7wgUDLDNQsjG3
         nH6CW4hq5rOJTbKOfMwF8dhKJfOGNR45Ey5CtPN06ZoiGBCDe5KKdwL7w5FAnTfnZB60
         siAXrkIdUxU+V4AwbXIewo0Q6uZ0SRHN8MKTQ7/5l5Owfx/WU1fQM4991Rautttu+duu
         rLe8mBGZzjcuh3pod5lpXdxsLN5AZZ0rUTPo2k+IX1VgDus5KfBNynbqVFpq5vujpmjR
         LEkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799857; x=1797404657;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
        b=T8aOIlgqjqmcdHXbp+5vxwly3rrQ2nJ2G3OAPw7mjjjX9Rnb59mdj3+o2J5SbUFg87
         yzSHFwZXv9L+CTvDSKe9Y3MV0lCHlRnw5HMsrmY/7Nsovgc2ue51RejXDFJdZ855bHtN
         e3kmXOjejL5xaUsQ5FZxUbquQQQbgKPpYIyodpcYs6MT6B8iS1hXSfichPJeFYyL3XPo
         BitEWRKRQJO3yXCQrVUdNTN65ZLhqrzkyYesRHo64JdB821LDYXkUHnutDadvcG418u4
         XfeIq5YVHYZCqGB4uFAv30zFnlvEewg4EOF/4zuiJJU7AQPOEg5rOOzLLI9qprVzIyHn
         xwbA==
X-Forwarded-Encrypted: i=1; AL+hErFmB3tY6zIijJUfEl6IfgPZd+mOL1hRx2CCmKWfWVWRDbsbYz3l5BRgJJLFFJ8i8dKB3yxqs0FkM30i@vger.kernel.org
X-Gm-Message-State: APuU4Z+zCxNLF2oAxmLrrH2PgG9B5UDbD+wFfCCZh5moUJgdcOcB1UEg
	dq7zXL5pZyybFT51TbqkGGsdkARX1aNbGBs2i/z6wS61qeQAvDgukKj3Goc+ivH5LPubBLZ9NY0
	wGnhPzc/GWwNQYGdwimSuwbmMIAS7wLu3R8LIIsskFJb3QJm3B/yS3fB8B2JeteAr
X-Gm-Gg: AZFdTZf2L79HcFnDOJP3g8nuXvabnentwN0WFCXaAqenD0Vpt/DwkLxRJevu9AbtWyM
	lzIXGZHyS0odF9fMSUxu2hezhahUUNW63NgwR/LWjtVW+BewUeOECazjvwD36dKHsf3pueLV6/U
	1Jr9BwIWJU6GPaMoTh9Dduo63vVrXVvfoZ/KSpiL8+Fw4j7smTab2SqAAYcN5JpE97K3h4ytS/D
	gd9IJKw1USv2OBp/O1ReJoyMVrsgqT1Bv0yln4iY5PJEBLdxvR3WrOoH+pzndn0vH8L3m/xMbED
	I22U+x3Rz9LDfUPLoNk+FnWB4wScsQovtFkGp+ov5CGm+xSthQ6/8d/vpX9AWa3Nk4UM6XtT/Yb
	jdE0ZAMNfct+G0VX0OJ7keN772cvG9W0UI+IAx/j/26lTLjc3WIC6QlL7yrNlwPbngK/q9neGzD
	krTHHGUvhsXw==
X-Received: by 2002:a05:701a:c9cb:10b0:1b5:a9e0:7f with SMTP id a92af1059eb24-1b5fe81fe27mr1326909c88.6.1796799857211;
        Tue, 08 Dec 2026 23:04:17 -0800 (PST)
X-Received: by 2002:a05:701a:c9cb:10b0:1b5:a9e0:7f with SMTP id a92af1059eb24-1b5fe81fe27mr1326887c88.6.1796799856626;
        Tue, 08 Dec 2026 23:04:16 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm4812425c88.1.2026.12.08.23.04.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:04:16 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 12:33:45 +0530
Subject: [PATCH v3 3/3] arm64: dts: qcom: talos: Add opp-level for UFS gear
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
Message-Id: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-3-8811e1b91326@oss.qualcomm.com>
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
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX8ko9mzUx5g6I
 qAtSC0ZThB/wxtlR2Xi82o1nBE2qgVW8r6k2LNHsLsnBezXddgn5ZVYLTVqeYZU45ZY0sQEbu5E
 wjBSY21P6CswCsQwPcl7YXj1d1kKT1E=
X-Proofpoint-ORIG-GUID: EaqwtM8463zldqomuUO3nt5eZbGyvFi-
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b18fd71 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=IWAy4dvJcaJ83IugCMUA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX8NnRI1BrcprO
 E2DwLWy/1Gjc77feVy4fNq4CPZgIjVJU2KcSljm3Cd6AEaj4x0nK/LdfhtWgjhckZIfO+aUOOG4
 QyS0xT1kUyVJlUaUCw4gT58bcmYmDXNdKB/P2UTrGRfqGT6iysdfFGsNA1IlZRvbjktRBAdxzSp
 /7DdYSDTGuz5etRLBy/OLUjtpRdjm9JQ+XK99ho44Cvrq3R0cNwBYYrA/DCRLDIHjMck92Ngp0e
 9Cq8ZvD0rYA18/CcsLiTkRE3I3W0yrvIiPEHsjRihFZKF7f8Wsje+sQSt1NmEDGZNoJ9P0h3RW6
 pgs6l2DNEaAJS+F4N0ost074r2m/HB289EmROaBUitizG9tZhzT/xj0yCR+MVdd8PXlC6ZRz951
 qeRHFMrtUR4Bo8pVIq/XJ5IZQ7TYLZaswGqcy3nB9NJAIT8lTP0N9tOtfp8j65zjBBCs0bu8HiF
 vh+ZNMJt8nlCzZky3jw==
X-Proofpoint-GUID: EaqwtM8463zldqomuUO3nt5eZbGyvFi-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090024

Assign the appropriate UFS HS gear speed levels to each OPP frequency
entry in the device tree, enabling proper per-frequency gear
scaling (G1 at 50MHz, G1 at 100MHz, G3 at 200MHz).

Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892..b9e21108637d 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -1498,6 +1498,7 @@ opp-50000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <75000000>;
+					opp-level = <1>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 				};
 
@@ -1510,6 +1511,7 @@ opp-100000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <150000000>;
+					opp-level = <1>;
 					required-opps = <&rpmhpd_opp_svs>;
 				};
 
@@ -1522,6 +1524,7 @@ opp-200000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <300000000>;
+					opp-level = <3>;
 					required-opps = <&rpmhpd_opp_nom>;
 				};
 			};

-- 
2.43.0

