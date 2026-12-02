Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199327;
	b=Ra3ouyOJt3ZJop4yzy0WOMXi5XigfIHkS+Nk/sUI3JoEnnEezAMCyFpUhng8TJqBVn1S
	 5C9J4zSAfDntiep8fOdINqYd/BqoJKidu3jJaqGRtCiuSWX0uL3sQgTwpEDHkxpwGXOFK
	 uPhjCS3p36jJeQnC6iM3Gn3TDvd4zRxgsSNw3VfzeeEVzCjFgfaDHJD340qmZkI3wkdVZ
	 nf2Tp43E3UZtFT8JOx1CInxbfkKdK4ZBI3fi5SwkpzUFSMiwtp4vCpQlNjqVnCs4LbSOb
	 KZyItHxY2CofnIPNR16pVjNMYuuvSCg4BRwTuQ7IA2SjuCpkve2ADkodjoxf5c+oDdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199327;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
	b=g69uj7T6cXktSynAVYRb+9vMMm6DS/ATDikyMqKkduDRn6b77nqe2Ah/LCy4s/Cq/Rx3
	 SqMtyFsDoNXO4JggCga1cWtkgEq/u4qtQxIaYpRFW/Qi6UxgR1zzaIdeuDviZBUmpS8uq
	 hWK1yldxTXvYs21Na7oTfpIWStmxdvUYyGncYVMT7vqTbk9TCrQM5eqh3OWlA5rHQhoU+
	 lfsSXN1n3nGnkfEPUilDjb77rcTOpnGC4yugArNf8Z5XYOEo+zxRd7Qi+9loH6D3pBMdQ
	 CVwCA2TiAg33J5zIef1QGwlj52r6dqLVnJ3kzYviAOXOxwDuMxxZD3SrTQKfK3HFrqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcFkiVbZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WpOwxrmn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B966A606A329
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 08:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B966A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcFkiVbZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WpOwxrmn
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2023576120
	for <linux-scsi@vger.kernel.org>; Wed, 2 Dec 2026 08:15:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=; b=hcFkiVbZfVnowVh/
	YyWqW3Kskwi7H/Sbqea6bev4lWNIeDNmNcz6YivPcQmsrJEiDIcrRK/pEnyQX9Un
	IRSSrf1rqjOd6aWZMyltL4+JU301Yfz6bbycFGCUys2nk/KvUHQNE9ufokNHVfA4
	Z9tNp/kI1L9zjnAEzF0W6d6ggFxz79MzgZK4POVUv/w0H5elVKAW91/ak525EKjX
	eTTXfDwvpf0untYVoMuU4v44Sf6GDR6ZJB6kd7Vq1evDXs1wstSU/NInJGiKmOw5
	EA7sXC6VQSvO1nIQR2DlsvNVXYxs5BkiUqVGgSnw+SDd8pJWnPDfBJ7vB9zrcfRP
	Ponkyg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj2vqr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 08:15:25 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b55f4f3bb8so8406828c88.0
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 00:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796199325; x=1796804125; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
        b=WpOwxrmntfM5Qy6USsHYxbm3fPdfJDS+K1Eh7PZnKdaskcMD0IFgeUQOpWj27c5yaF
         AdOG4lc3Y70cGUkvGxrK7duFI7JNQO1yNPqmOoGkjc6BWhx1WTTpb9cJxSmyf/uL2C/+
         HmZHXYj08b3/IMYKmb2BffMcK6X2Uir5d5A7oZTd63yR4JgLTdBNwzCjGgOmgfJi0jpE
         mRyQRSRpBImNoFH7s8pYZPpdZtnwpYNqwrimE4x6olB9AQKjruXeTJz30RdS0uCDsx3N
         7XPMYkTvDxop88EEXIWBREu+7gQvNMtEBBvtNeTC4rEii+yd9tZQmTcdZDylMR/XbAQZ
         H/Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199325; x=1796804125;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
        b=cZSV9f7BwIdwpAVekafMn83dYM331A6IJs2YNMyvurUx3oTotRrXjT1NlJLa26mqNS
         aooAhiIh7S+9BLbgs3eN2sDJDMP21M1pHz0cBKJ0k7bpwlT5DM7YGTMY/4Xw+LgdyPVN
         pL6ur08RzW3o2Di/Pp+YVqACJID5tBuMkRUJ74kK4FcDEZhs+ITuWiSNOwqYrl1y+jSX
         ZjM4qAjr6A1Uy0rXb2ds3EECXOtMg5jh2/EdIMfuARRcG+QOHjzc8kEuWd4Zj6tQQi80
         t3Zy7XgQEZnWCbVhPNb+uiAGlHLkakc19CWyb2kVpm6FdQb0SXWVVvEurCOhvVm+YPez
         6NAA==
X-Forwarded-Encrypted: i=1; AL+hErEnScoi/ZoV/xJjmj9SYSstODWsJxkmHrznzhz/1kWQvuNFYLG7Ql9rg8S7yGtq5Tnpq/0fSksqepfT@vger.kernel.org
X-Gm-Message-State: APuU4Z/2BCxuMmHkPCEARJjEmNGYXMyNDIQ4iV4rdLaPILEcAVTROQBw
	vPcPN1o1OnQ2vmEF16i8vQJrM6Z6casQnprjtWsnaPY+VgA80vn+xZYqYYk0i3tqCI+tUhfMXXP
	qaNiqgSGqzkMWnEH9UVvlOvfm4U12tQGYlT5tT/38zRwhcSpQfiPjKfgb0zwPt3Gw
X-Gm-Gg: AZFdTZf2MeDwvfalYJugS9F4F3fMZvG3QVKg8qkNyr1Aua8ATjW9p3aNtGTqfaqLJrm
	7kpWTPFI0Xz5TGloGS2DPR2RYcu3flfn/VBmv57cQdWnaYsPpqP6OiNxC59fArJoK91oQ0MWmnf
	ZSdsNPAPR+EllnPas1tOQacOWMHtBvkm322ouHsnIvW0dnVsZI26BwR6GTblnhJSK3wHfgF/nZK
	c3WME90eJIEURyBKTU4BarZEfwej26phWchlbAgGLGOHiJXqj6XJ3uQkQROifZ1JQ0m1rGW4x6o
	vRK6RDfb6rJ6AcePegNjzQDDL1hOczsx+VVBUp6ph5psQ76aIqicZ75Wx/yOReyl7hAcoChjXzx
	6iliuRKccIg9NvVK2geymw6dnoFCG996eJ5u94z7O6fTHkbwbTEnn6ra35RDJxdScWs1Ixwczt8
	dw3HZaiyUxEQ==
X-Received: by 2002:a05:701b:454e:20b0:1b5:4401:9d69 with SMTP id a92af1059eb24-1b5569bffbbmr33449054c88.25.1796199325251;
        Wed, 02 Dec 2026 00:15:25 -0800 (PST)
X-Received: by 2002:a05:701b:454e:20b0:1b5:4401:9d69 with SMTP id a92af1059eb24-1b5569bffbbmr33449026c88.25.1796199324663;
        Wed, 02 Dec 2026 00:15:24 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm88145403c88.4.2026.12.02.00.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:15:24 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 13:45:00 +0530
Subject: [PATCH v2 3/3] arm64: dts: qcom: talos: Add opp-level for UFS gear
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
Message-Id: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-3-e2fe4cbce19d@oss.qualcomm.com>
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
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fd39e cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=IWAy4dvJcaJ83IugCMUA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: AXiBHiwxBDCZH-3tcaS7aQCRKWtZxONr
X-Proofpoint-ORIG-GUID: AXiBHiwxBDCZH-3tcaS7aQCRKWtZxONr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX5njgT60ez0lG
 0wNGIZixAWcJFaeUDaMnAF2wW6Xly1UxBPzdFyTxTKwqHAeqfH/RqU4Pfd7aLRCmkNspC+WSSUy
 E+1RLrMzttnxF4EG9cUcionkxo5AxBs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfXzii6fZskhG0T
 1J2Xy6mD3+qULOmxS0v8vD6bUAhWzBe5silIS0xQ83czdYTarycBFIwTNbYjEkQ4wKlvIkJYmvY
 7zreS4hfn+nxduaoNQQ4HNMMla6wxwMEdF+DE1ZzV/w1Utk9wv0cJ6tgtessyx32Qx2EhxWt34V
 sjFO41xj2xhC4Bd1K1jN0BIhUMp16XdGGv7MCeSybUJnvlXZrtMeVGLeC34l/doCWnVHaX3VNOV
 Oc+zXQx+braJRZ1Gk7YvIEBiBZT1h17nBmZI8JxbgDARXWLkkR4xsZJUHbbIfNPNvbhHrmB+gAi
 KIZwXkgRoHJRbwyHj8yPziEQgsF0S2SH2HeOaQDW4RIXxE8YIMUW7M7zX6+G8K3m9sq6wShX9nm
 Od2fNCBHDjPlZIo/Ustzv1+jDV0C4q48/h5tbLOeZu9qCyWHUF0vxD8X/DVg0+C/4y6RXOjxD3K
 eGabSmdiLMsQJGCypPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020032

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

