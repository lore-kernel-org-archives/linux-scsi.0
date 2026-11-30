Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028018;
	b=uW07NzKGDTNZNLmjEUB1DOGwLqkm67VFDo1uZMCwQA0KPcCM3UE1bHVu0ijo3zi4rPqe
	 aurYNO9QtjO2oHeSX1fht2froDm6W5L2ns4rTAN6DFY+C27UAMRHklULAHEkI6CQjQNmZ
	 TFzf5ECNe4dViNcLT7Wz210+fK7iixhOqjU4PUrZxqk1Lmd472DIBs/2etcFcJwSJABpJ
	 pfw0w5fkIQw/pMRCwTkK2pNHKwuoxGSNw6bhKMsRBCAsr6Ct3NNWeZqQoXuKZmnbgCJKQ
	 rt5c+HZmKQFl5fZ6WJAaWpguaZKvRgERPwBd2wkxwP2PS7dquEi6tkyfoBfl4GMhxWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=;
	b=D228B/N3NEU0Ptotp5vF6Bvpz0oX+vmh+9RYkpl47uMFansaa495FtyJi8E9haLjlluW
	 vM/AboHogPUYBQEs3GUf4EAWAh8c0acHuTLv2rq5cIT4UIg2MvMkyjot9+++gGhBhi1FL
	 Vxnr5uqjGYHT86A1C4lBiKNUCrNICr4qK3ATC16Gt5wWxX8EeOGOWSwDAu5N2Eq/k60aA
	 iFICDe7e03Uw+y1xDCiZZF2RzRhBwlS94Lnp91kumzIfH2hD9rOq2WMrOurpcrS+kiwHP
	 VPtqJLNPdWnWH/I/LloWGW2qw6Rp5Bqb5bildUMHdcuDrXqB9mCERg18z4BEePS2gJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bQOlEoy2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bPCq5MpL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C5E4606A31C
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 08:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C5E4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bQOlEoy2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bPCq5MpL
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GMcR2039627
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 08:40:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=; b=bQOlEoy2klWIOKsd
	bVVRjwvL9Xeew0KgEznX86oo3m6sjG0MejDlMvdmGV3q9/uBwF1rQXeaAfsjyiZu
	q1LWyN/Lk7ZbzsvoAT9ljOp5JjK8xtFF70CpZdU4+gXcffWD4ZvqK0t5OUfZ4xH6
	sjbaKDoE/NLpE0rpy+PM1olMpf+vDaT/LwEBOJxDfhmKvfM1TgEQNkLC8AwhE+fZ
	boMh50AzhFxCmitovUaoJhntPQl30WPQYrnB+jCWpixpxOGC+Fs34Edicu1GU7mz
	rPqOHkfIudy/VWRzBbKj3rhWxoF+HayXOAuUlgMBxQN4843LY2rgapj6A0qnYwyJ
	xx+mcA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qurrf7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 08:40:16 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55cbd8c22b1so16659201cf.1
        for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 00:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028015; x=1796632815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=;
        b=bPCq5MpLXlDKYeSi6/HtTO3qRKjXBnOGhrO644IpSdvk/a441DIkL75z4AmFdxqvFl
         o02OnC5lDllRtgEvuhlxQ97U3pLzJHzBoV1E/IYCCgSyjRSVypE4B+c1CqAv/x3i8R1q
         KTqCzfWtHY4RfhuD9vOy/SpmoJlzRZAqYZRngcSYwDihsv+J+FzwPIyC11Jh0l3Sl3Jp
         NtaX4t/+ud5IXCa+XT4wgKRkDzjQuzexxF62J/kFyKc53ESR0gfN959+owoRgvgvy6Lp
         hVTzfcVNSS0rkS3f+6q98KMMQEpJtGHKxEtN0pI6/Jg/t+wvWenZmooUlbDIRpp/uDRR
         LPiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028015; x=1796632815;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=;
        b=OaifKGlapfMG890pp7Oq2WuA501zV2O9RyGyBejJAVEDHnkCK1WND3MEZ1VV0fH6QP
         hmhZc1XigMHMhTXYS5QOwJAT+GFDD+2RSe90O/DJfe4EiXkRvdt756lK6G/v+V15JDjo
         iC/L4c1+PM8HNAt6TlevBgIt9VIbQG0ROuiOxbeOk0X/PPLeMOCNV5RCdDG9YNTkRPqK
         zwwvkDaf3kqLYabZHEKINS8iWZAAmpvOw98KrAJfeGS+YPqBT5g3+JKSh7iQ/QkvgEut
         GIaLF+Vh/np3E3kI2AYz63iuzPaAf98pV8AUDEUzalJwJUZGBdmKhpw//BiR7weslbtG
         H1Gg==
X-Forwarded-Encrypted: i=1; AL+hErFQJdDAO/ThFZNAn61h1QkjS53OWEValztdlPWC+GjA4V8nq2GcldBUEias8Ah2bn6VaoGMU03LN8g5@vger.kernel.org
X-Gm-Message-State: APuU4Z/wOPuHTiokPukmYoagGc7j4ZBT55gq09vqFMdLoua3nTwOWqMx
	7mTWEZ6wYDOT7zaHxanq072pFbjmFaxsz+rCCD0+qlAHlZBcY7atw5ayFO/THulfHxPz1axHHDJ
	hnsWAtQZMlcZ9fuaSk/sOjmFQRU1UwbHQB/fbD7dXgyv9VcPvYwm8vlA4//Js9Sav
X-Gm-Gg: AZFdTZdkPK4xZTwwJ6VBxdFdB+jGw3RrIAaPlgNot6lZCW6foeygybAtyLZH2yE27q2
	+073ziPKUGFiRqPJlgotz5dam4nZk3GkJmrpzRhusQmgUv/GyM7rVgYS9mCTIDoQV9GRmjaQqBI
	arDlSLI7ZqAkLyCQhTVK3gMHz+/lzq4RQw+gviPPKoKKBWBxNL+z6y1HDnIuyQ27zgNCVthgLAI
	dGEhSQRt1fiFbfjdUVzEWx/8HcEnvW0ZcNE2ZOXuTw8QDrFH6z9fRrAjc9OFHAdIbmCU9dRQ0/2
	6a6f4TKpcge6Q6U2yOeqpePmf0qffCjJYgT4z7Fjz3ic/9col3KX48C0zXuP3oKqaTU1adm5tcz
	pHkqg6TlA8SGzJAGhw4OF5FsLs5d1icYV3jgPCHgol5rHBpGwEbD+7MA6TTs9/D7poHFsfgM=
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr580978971cf.0.1796028015310;
        Mon, 30 Nov 2026 00:40:15 -0800 (PST)
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr580978291cf.0.1796028014776;
        Mon, 30 Nov 2026 00:40:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b00117dsm1129622166b.80.2026.11.30.00.40.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:40:14 -0800 (PST)
Message-ID: <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:40:08 +0100
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 14/14] arm64: dts: qcom: Add Samsung Galaxy XR
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com>
 <20261125-halliday-dts-v3-14-5c8311c0b70b@gmail.com>
 <87280d80-9047-405b-8dcc-11276d34d2dd@oss.qualcomm.com>
 <20261127231445.3623202-1-lightofmysoul@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127231445.3623202-1-lightofmysoul@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: MX4sfLFVTLWJE4FPYiymIFK-aTdqRA6-
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d3670 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=s1-vNi7zKW0dCdZMMZgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX8Q5uBT1ilq3I
 S91nLIjPrTQQn1rEjjzJ4Bvg66lqFmMDSywx2tQNceNqhkIAK9kB6hJMgiZsGQXH2wKLlSa6Ups
 7Tqnb6eIPg6xa/+kRAJ7MlbNvf/Jhd+yQxfXlNg/FRuQcmYWyd3EbP3aqzkgpsxkrqe7y/YTmoM
 GKxR0Zyv82/R7KOp/i1UUYLmGAVj3eJN3mNt47hWf6JhLtYTKdoYPJXAson/qgggZnkH3BULL6L
 4xe+y/k6mab5H4g2gvtNFn3szIkoeaa+bl4LlZhR3CCsiELabcd1/aPPqjE0Kp2y02z6uvREud3
 tukRdQIQiD8nayQEoblThOiTjVbD25an1j5NhgIO3kwWEzrx0eDGs46IHIByLyOITT7eIclqST1
 2C9Z6Fwvbm6Zrdrm73nd6nvuQkjYGfRsjnjSq/FIsCab85rv7yZSnjHbjoDaSEzfeAKCxB+ZIXY
 DAyw+6faWi7CORj1ONw==
X-Proofpoint-ORIG-GUID: MX4sfLFVTLWJE4FPYiymIFK-aTdqRA6-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX4fRWTkqS30ru
 gkVz7T209dXNyacTvRGU65ZAN2eX18fZwHcr6GO98b86uI9m/KREykTJxO741v3ZigjcQP6uFjT
 vseLYmNLV6Medz9FOOMUmXRd+ObxKDs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300034

On 11/28/26 12:14 AM, Stanislav Aleksandrov wrote:
> On Fri, Nov 27, 2026 at 02:58:40PM +0100, Konrad Dybcio wrote:
>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Thanks for the review.
> 
> I've implemented support for almost all of the hardware in my
> local branch and I have found that the headset exists in multiple
> revisions.
> 
> So, I'd like to make a split:
> 
> rename: halliday-samsung-xrvst2.dts -> halliday-samsung-xrvst2.dtsi
> add: halliday-samsung-xrvst2-rev22.dts
> add: halliday-samsung-xrvst2-rev25.dts
> 
> The .dts files will initially contain only compatibles.
> The real differences between the revisions are the DMIC drive
> strength, the display panels and their supply voltage, so the files
> will be 'empty' until I send my sound and display series.
> 
> Is it OK if I send the split in a v4, or is it better
> to do it in a follow-up?

Do we know if all of these revisions shipped in production?

Konrad
