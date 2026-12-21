Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836347;
	b=LrnEdyH9tVAqjQNIhkaEOaonG5FJK7L4gpTEZ8ZZ5NPFWrbcQu4dg5vIII9rEQ2I3ki1
	 XlgN7Jg64kWTu6U04YsAx9ea3jKXn8P+hUG1T6qcHhc2dcb91xATqrEfPYxpgmTsAYUsH
	 KCq+td9BRTysz9EY+no7RSniN3kPJIQO7HpJY0IFOw5r4kqa1bwX+QMPDhy6VzbqQKLVC
	 riarRqM8WXykjfzacth4zgt+rj7dB0u/Gf20fNrzXAUxOs2zOHIbzsexM+PxUBB7tGxZA
	 yAOhxdFWlGnpMrv0SJZp4Wja2G0cNawJZMBwgU0s4XZX3e42Y6In50xL05mEMuAajJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pchnqvey3Icf485eDIkveWfQKljqC8+Q/FAjYVEB/Ng=;
	b=OYlJoyPVii3htxN1qtocRjns96niiAnbbr4GOhDSp0XMOaWaqqPArN4LWRMgObZBpFmp
	 sw4OYUYpyxNKZDDh/cFrgtaOz0wDzNeGxxzWv/7M5BV+jpCdPwVtkNVkZ4WuOE7t8z+wf
	 hyyTRuGyxSwRYwDx6W0fAp01OMuOAEd8Ik+Be4x+VSXYe/1mxwpFRDjBc7SXgjzM2zOin
	 ZWXb1x/oCAg9lcr/hC3HYrz3icyQsuDo76yapdNYtq6voQjwxT8nK/TDqVdLJhYeOuzw7
	 eH6M2zavKcPab0dh0f7MTVFOhdyiXJH0VgYuwRa6f4IdTuRJPT2z9l8Duu8yj5Zjqdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EqfHvda+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXzyiBHn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68FEA606A335
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 06:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68FEA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EqfHvda+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXzyiBHn
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6ehLt3625185
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 06:59:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pchnqvey3Icf485eDIkveWfQKljqC8+Q/FAjYVEB/Ng=; b=EqfHvda+QPuPWc6V
	ntVwJCxdsyouY2nnXjLol1y7A+SDOhEEKAlTMrZmTal2uhoimwvJya/5IWXTNtRk
	5yfq0ABq3ew8AkUJTJzFlrK60hu7oNTAaRE43dCgE2jhhp19Q+VTrEL9sXImxUj/
	Bx8j2yTiCa7UvI6+TEfbHaMX6eD8A/td3Dlha6aPDea8WlrYcMHsSVEVtKSlenUr
	9Uybe+QpauT/Frm59dbGlTQvhCOyRuj/EWr0W3pe+tkPXqm0l/4s/lBXKrDQz/gA
	AIywRMEd1xeoF31EQu6Bt54aS0nJh9OGjke+1/IDZRvTaLGfwjPRmfPNqXiR4nOX
	GdzkIQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2ag1um-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 06:59:06 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b960b7c547so4021301a91.0
        for <linux-scsi@vger.kernel.org>; Sun, 20 Dec 2026 22:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797836345; x=1798441145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pchnqvey3Icf485eDIkveWfQKljqC8+Q/FAjYVEB/Ng=;
        b=VXzyiBHnmbwp3PjaEh52q2wd6TRi7b3oHeCAYKqjUhJFkUX2m/XH9DZuCUYj/9VFz0
         9Ccumx2ixp4AH42kN+ZU4QGvxpPAFpueNMQ8TTqFuayV1l7PoFENtkL7dyxaoz9UlPKs
         7lG08wnChRRcdBD50095kQiKlQX5YmpMG6yZLU37FhUpgkS3ukQaBsdvCZMs/4yxp7Np
         k2Clc3pFqgGfyuhZdAPF8mC+svbQtrf1gpkxBXHZ4sb5lBqEbFwwl2jGrPu4lM5duPuv
         tFJE839i4N6G/ltS4dyKNJLYjM7azwdQWIm+8dTVcJc4PPK1bKdHNS3TtZOLy/cV1Otd
         D37A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797836345; x=1798441145;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pchnqvey3Icf485eDIkveWfQKljqC8+Q/FAjYVEB/Ng=;
        b=BE0COuHsLR1fJWHgpAQ3GsisspJPdor1NCXhtOjNtg8QTbmgzwxsAUQi5XEQZyv7Xe
         Sb1qqsyt1bfNKLgsaeWmb//eruLJdXAXCbWnD3fTsN4OXbPhO9i4tM3ufA7hV1uPM7xF
         jFGHa6MeUMsGc3EdfZIERxkBxqpHvXmHNWQlxVuqL6Umr/Uq6UE32RJ46v6uqhaYQw09
         mB7lOzHEO9Ais7BQHrSEj1+bs6B0r53NVNlGP4kEKNdqhe8JvqooZVS33CH3wemXSDWv
         A5fXFbt1BpiZ3UHmBcDdwLAjoGJMAW5UQxo9CbhXqcGMqmO2W6+I7N9JEHr39qH0m4io
         NbnQ==
X-Forwarded-Encrypted: i=1; AL+hErG9tzp2URUcoiGqGqp5DEv/xNovY8WQ46lUYU5bGkzNXJ00PykOKmJJQ2C3/BAI8EE+jPwRJs2kNMyc@vger.kernel.org
X-Gm-Message-State: AB4q+uG+ih67/dVKFyyksXr3kg2yNchsazpFYeuNLT6u2XvzmfbaT2eC
	8I59mIDrqJeNTLhw/Gsc9L2AX5YEJ/I70zbvMODvZr6hprZPz50UbSAZ9jbWzMG/EY8p65n08CB
	wnv+3m1CLw8NFYWDOqkECpMGb2lpNviaiN3DhG85yjFOQjGBHUn7o/VsSVLOq4alk
X-Gm-Gg: AZFdTZdxSYi7yYECQfUHo+ECxgLtxD9zdaNqTvsuZ3qc09jWq2C+4Hfvw7ar1FTU4ML
	4Bsv0aOshtzxLfCa02svErYoKGbedGNwUMP9WpA2oqlzPpNiBctUqiyVc66Uobs5yvJ2uQH0DOV
	OYbS5DZONpX9/e01NL4iFhhMMHFM0cs0kpZtaMwZkqWh1i9E4hVC+HFk0KKSJiPfKdrfB3gdyU8
	3geFDIBHPVhKnEy5XcdkyURzYvWgpLnUmmv47DFKRvs5v40W0ze9HsZ0X0c65ou5HzGDpT4+ozz
	ITqmIP+uR+/3s1d094wHKh0hK4gj2s8hJeUdvINp838RZDvLRKOWuaJta4wL4jhn884dKqIWjD3
	E4I8cLTSDRDUGUVrlMx5S2v2xsppg6/WrQq2unBUS4qggweO6c+rjFImCeawOdHAkA9FpVEyxIi
	gdG/QQnLFkw5YT6Q==
X-Received: by 2002:a17:90b:5288:b0:3bb:9176:cfbd with SMTP id 98e67ed59e1d1-3bb9176d1fcmr998129a91.30.1797836345244;
        Sun, 20 Dec 2026 22:59:05 -0800 (PST)
X-Received: by 2002:a17:90b:5288:b0:3bb:9176:cfbd with SMTP id 98e67ed59e1d1-3bb9176d1fcmr998113a91.30.1797836344826;
        Sun, 20 Dec 2026 22:59:04 -0800 (PST)
Received: from [10.218.42.123] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm5346185a91.13.2026.12.20.22.59.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 22:59:04 -0800 (PST)
Message-ID: <e1ec4507-2520-4865-9d47-c018c3879b0b@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:28:58 +0530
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
Subject: Re: [PATCH v2 1/2] mmc: sdhci-msm: Enable ICE before enabling crypto
 support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Eric Biggers <ebiggers@google.com>
Cc: linux-mmc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        stable@vger.kernel.org
References: <20261112-qcom_ice_pm_enable-v2-0-177e454d6f22@oss.qualcomm.com>
 <20261112-qcom_ice_pm_enable-v2-1-177e454d6f22@oss.qualcomm.com>
 <6f4ca9a0-28d2-480d-bfd7-715db553496c@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <6f4ca9a0-28d2-480d-bfd7-715db553496c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX42yYfpSLf0gT
 KbYjPeUD06YSDY4TaEuDOv4LPul1bJeHCAl3FTRJifEZjkqT4EQ8EfhlXEaTLY7Bk3WzVwjEUKs
 0+PQKTG2avBuJLLLPdjP+ySkt7lvq1s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX/LoVw2hv+ryz
 JQkOQ/KXA95LOGi8Ebixlcw4pUXxfZad1bOYmUEkDM66zvt9atbbyYNpd+BV6SHlJSgJujPjppL
 UdRpidM6bT3MAW1kp9JF1W2qSsMr+EU2KNL+JuFao6IEp6nVQxJ2R9xt/HhxQt1Eh9Mc+1m2PL0
 eL0sbRparPkiu5BouBlDxviyXNjddcDSvyXenAh2WZAICHq7LWZcwTFMyb7fj2AYqfqoYKYFJ6A
 tRidAgrdlYpLCYpbPB0B2E3jgpVD9fgm3Ycx7f/sJp5LV+oaBgpeZYg4UbWJ48pHxoF+PJwuK2A
 B2m21yIzj80oaxkuvy1xsBxLP3wcZzACPCzBFeR2valRyq/hClCf4bzAu5/oBO9PFi47UqrXE8a
 M9XTd0l6eLgrMxowRrsjWpGY69v6bKWDciLUgoAArUfUMo0vpDV1FlyAIs0ex6/4nVhqCfIqC+A
 e9dCxjANLHuj0B/hI0w==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b28ce3a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=c1d53tB02GU5F9NG7IIA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: bJxZDP4jC4yd51dgjBSjhJkjYZuPWp-_
X-Proofpoint-ORIG-GUID: bJxZDP4jC4yd51dgjBSjhJkjYZuPWp-_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210019

>>  static void sdhci_msm_cqe_enable(struct mmc_host *mmc)
>>  {
>> -	struct sdhci_host *host = mmc_priv(mmc);
>> -	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
>> -	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
>> -
>>  	sdhci_cqe_enable(mmc);
>> -	sdhci_msm_ice_enable(msm_host);
>>  }
> 
> We can now just set .enable = sdhci_cqe_enable
There's v4 sent for this series[1].
Kindly ignore this one.

[1]
https://lore.kernel.org/all/20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com/

-- 
Regards
Kuldeep

