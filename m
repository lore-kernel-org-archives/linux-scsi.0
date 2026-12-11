Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997460;
	b=CXofl3TkT3ht+eiJ168qW5wUETZ+HhlsdseYpvfozL/3yv2JAABwbTIfZ9oICCc/E1pP
	 hwG0NjTL3VkJlWaWi+129A0xhP1/P4h6v4VI3HuTEFQfTH67M/c11eq7yBL81Y/BTvfe7
	 g4hN/YTiMY1OyoZ6XJuj9JsDz8XvvP2XYpsOpyrMHFFnEg+qlIfNokkeerIBhqJAcB0Xt
	 lqku+cjXKvmEidZQi8AuLuQ0WZ8I92mMmMnNriyOZlyvlF/Xj8oz/7qsPAGB8E7ER/CMH
	 Y8ltpjIh4JVqKFrHK4BCKrfmluXgGBVZk0QhImT5InSRZvT6N1RotnlWO5khs0JG59A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997460;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dd4iAQ+fUxo29qxVo2yCyYQpMRRMELZBwthaBW61Imw=;
	b=a+KGXhGvtbz47aS0PtySSBDwSGE6YmVsFYSNavmf1p2qrf/nSLPd+cxKTpjRF61rna7P
	 rs6CBJl8DIRz7Vo0QdZj979DM/8gzJQU3b7kD0GgVU3LqAn5N4MUBi1Qxg9OLECYYcYjG
	 NtIHiUCVlVry5SZEdDNr3/7zFq1FuhdVzMigskIzj5/8JckmZ2+YeuRtC1ZGZ+U7bc1Ex
	 YJKGlTOQFwP/k3vvSiONH1Rir/CRccrvJWM/tBp+o/xCpzdiQ1v0GIO2ExvQgkxbb7XmN
	 Q0H6qpa8yJWROIFuOH/LXf68RVbPdfA+3tw5YATYbXmUBXoJBQxRNZWMkro+ZclNfZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ejoumA5f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TE+XWOlD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE80606A335
	for <linux-scsi@vger.kernel.org>; Fri, 11 Dec 2026 13:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE80606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ejoumA5f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TE+XWOlD
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qCBV3115225
	for <linux-scsi@vger.kernel.org>; Fri, 11 Dec 2026 13:57:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dd4iAQ+fUxo
	29qxVo2yCyYQpMRRMELZBwthaBW61Imw=; b=ejoumA5f50oSLOUZvICvvxSXERe
	jKj/5+RcoawhdLLw9YQWmbJmnns5izMx4txTCYln3CS/jZ/5fmmALp9RP+ZzmQvQ
	UtWCsZ3r7+YQ9xctIeCYSkV9U8IDo5xqBFjaoBqGqcaAEYBM/NDpDFTTRO+eVI+W
	Lhjt446hy8di6ekrwuRKmyWE2DWWaZ7ehp4QCS41cG/kDqXgajVxGn4nCWbhJXet
	feV1o+s91HqC5gJs5vlZ1GMU14TsjC4SJtaBFYP4JQwaSvC1v3v1XiYewtlJjc5R
	H8hIJkOTMPXT+WVd0pcuNW8jXn2IaE4erVNKkzDWHzoo+rFnKmv4WNaJ5iw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htk7gu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Fri, 11 Dec 2026 13:57:38 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0651873abso8614105ad.2
        for <linux-scsi@vger.kernel.org>; Fri, 11 Dec 2026 05:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997458; x=1797602258; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dd4iAQ+fUxo29qxVo2yCyYQpMRRMELZBwthaBW61Imw=;
        b=TE+XWOlDxgwHdeMCDH+etRhF9UO3b8R8+0BnwHHGnSMHfCSeGhrHqqJnVhgS7HIbYe
         EjUBJlR4DZsH53mgl4Mu4OjlCalXeHPdA292cfu+Ox9T+WV5GDHGX8bKSE4UXL2+vCXd
         CpReHCD1MckOB3j+CrHeSz3vASP+iIuxRIDQRprXUWC5E2lGzoQoD8RPokOgCq7XNBEt
         qpuIghTN4siUTma9PwkOt2CePmzhrA26mIF/gGwRlFSB3x2Z2x2GT80AzyF9HYC4ZPoR
         M59DyNXiQs5xXWLccnjiuyix3AIOQiguiDRRRtfwOyM/G5Pryw43wEBGz5ksEO+WCqWd
         y2sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997458; x=1797602258;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dd4iAQ+fUxo29qxVo2yCyYQpMRRMELZBwthaBW61Imw=;
        b=fqRpCqA2gKfr1PO2TD0Oja5nAWU5qtgVqlkOe0jqPWbYMoVgVv3GF18sok+89o5oiC
         egd8uRQPwaQuU3YQrp4oqf/FlxR1JjhqS+qnVKuhAvpInykw4NbFGPqGOLVOR9GkE+hn
         OmUgk8xjQVHaCI7B1lkhEpL1l19d/GHzOdaf+wX9pcPuonXX17940cnlkV3yQ3QUqs3m
         6aAxK0BvIl9r4NVic1eePQPCTeEssPxXqfMrYkkaGiKzTpRleshuHCVSH6f1+ApXI1+y
         NkVmjf7CQGo399GfjMN+y8RBnGxPdit9Bzc0B4iPFuHLtiRoJyybhh7CDaNIE5mSVKaH
         juHw==
X-Forwarded-Encrypted: i=1; AL+hErHtNarFNTBPqQZcT0hRy9tkr1q7/qyvVFt+du2OKgqlfa9fhrsIzUZMvpm2ZOYHeawUGlmzjYb5ZaHr@vger.kernel.org
X-Gm-Message-State: AB4q+uExqgc5AoH03yWHQ65fYNOfLyUCStd/+oQhwS83VelfTbBrsU/H
	3Nm0mdgNykbw37VM7SM4W/+mYSwNMMwyyQBv/oA3X+sQhH/UvmFDRFnHrxdyt0DVYmYxm66WBUb
	taxohK0x9CQSHFZRC5UizDuUQUB5hXQzbmCCNZrmeTtsrNXIo3eGo2G8St695uGTM
X-Gm-Gg: AZFdTZcBTbBcFqV5bETCbnbAuwHSvcN1zJgqbJ/QoBxj0B1nHTUncB3IejiTzS+UwsU
	d9AJmWuDdzmY7bf/y6vxz28wE+zcSdXOVw9UrLDp3aOzse0GLVXjb16kNwa4mfSuZDll8ko+v1r
	+2DIRUzW+oZyDBm5mWPwpVnJTOyB3ljSFQxPJMxyiTAAGa8lmfoa8VqBCG23vvoOvCc6tuNa6OY
	fPDNjWS28kKNp/1cfoMM33pEHQHxrSEeUGDetjLmBQ01FFbktdCDFnXTy8IgUivMXcRF68Dju3o
	qXdJe6t9IhJWE8NhcDZEmzHAmPUGyd+U1YBVXGt2XR0uQeN1uE8alB1wifH9Uwepj6JLwzPmLC7
	Gact+dopBjAISZfYidSJ820zBI7n3QGoHhpS+AgbAX2oTLktm+fOf2yrtyF4Y0f/9RkNu+AC2ot
	53RMq2FgDJvt8msRBUnsRirvTYu4/by4PKvLMlis0cmUYv5ZQqiRw927xG
X-Received: by 2002:a17:902:fc85:b0:2f0:436d:bdd4 with SMTP id d9443c01a7336-2f47b8fc7a6mr25405075ad.32.1796997457721;
        Fri, 11 Dec 2026 05:57:37 -0800 (PST)
X-Received: by 2002:a17:902:fc85:b0:2f0:436d:bdd4 with SMTP id d9443c01a7336-2f47b8fc7a6mr25404755ad.32.1796997457179;
        Fri, 11 Dec 2026 05:57:37 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b720asm19461945ad.72.2026.12.11.05.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:36 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3] scsi: ufs: dt-bindings: Add compatible for Seca SA8787P UFS Host Controller
Date: Fri, 11 Dec 2026 19:27:29 +0530
Message-ID: <20261211135729.1188667-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210-defiant-brawny-spider-beb36c@quoll>
References: <d661a40b986e72a675a5315a7adec299833dca49.1796843892.git.yadu.mg@oss.qualcomm.com> <20261210-defiant-brawny-spider-beb36c@quoll>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXz7qwA2u3LnRh
 LJ6l/69Pj2svY/nbnbleXZzoY0Mft12xHwLLYL5vMH49Do4OeKE0wA/5y0uuWx+q/4upRGxfP5X
 keZ4wke0LsJib2MlTDBqFzKEdMkBWtg2soBrooYghHrD5HfP3UnOCuET1lqAeH+WoFMVCjx+BbK
 L9+NdioICCaZ5eAaS/eg9D7rXf9w6ZTspahiN11fgpNMHI5guqxODwyj8M1LL523LO2ENbbatpY
 KUusG03wr7pPrtaFTqHME3xlzKUVpmZ9/4iL6Hv/4wtg7RlX6RiJc8vpTnlPnuQay5IuOyShU0j
 ARPPZMllYRe5eWE2STSJfonyKuGx80nm85JvpXioOIt0MRVKOWiayPUz2TE7glIatf7+23B8wPP
 I30zxS2f7AqogqdS+gE13dODabQEQHN76plwQQlZE9gJmwGjsi3vM8rH7dSM6ySRWpBO+ElTSaJ
 7zXOnWWAdWKj4IzjlWg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX/jWvgZNRihmO
 v1EbPCtyvdFOV1hpxUkm1EWhLHFvSfoqbIvEnk408p9EevOAWaKtryVlcrnteV+AV1uTsdcZr4l
 gq+RSynD9ESBrUV2FNJSufAdWXLQCo8=
X-Proofpoint-ORIG-GUID: EZtk_G9Sicq-2dPqONe0S2A-tQHzz7Vz
X-Proofpoint-GUID: EZtk_G9Sicq-2dPqONe0S2A-tQHzz7Vz
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1c0152 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=A4BPEwViHqwh3FuhVAoA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

On Thu, Dec 10, 2026 at 09:25:12AM +0100, Krzysztof Kozlowski wrote:
> Your commit msg from I2C was easier to understand. You speak here only
> about Seca, but this is not exactly Seca but some specific model of that
> SoC with different firmware.
>
> Just use the description from I2C patch.

Done in v4, which uses the description from the I2C patch:
https://lore.kernel.org/r/89ff7849fac80d644e36c8df4f3da3c5e79069f7.1796993526.git.yadu.mg@oss.qualcomm.com

Yadu
