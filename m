Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899581;
	b=dQo/1gC877M1f9pid95U2+Vw0E+j1/VEPYSfpB3NJyHxLhCCNNY5h5LL8FjMPl4bNuvD
	 TV2GE+KUsdbgGwZMm+4VDKj+v0WBwSf06awDH0yCesC1W/qgt/G5Nm59F02FYOdj6jmBo
	 rN5bPKBAc3iZnS3F8ohsvUNl5GgmUkG92uF6KVggvrcjJvlpXgUWr2rpNjWiFD3W29xOh
	 YPTwy6pbkyeRoYMQxHaS/vjf4he/+2TwdzYQtl3u+1fNBEiffHKz8bdya0jdi6zWNFG8X
	 F8FKWm3PzqaiV0WACU/erqHdq4nIQDBuEkO5mtfP7U0tnfS+yY5xDjw42T+NlltWBKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899581;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9GQ7hyQN3pnwIYYjKfDXg7VZQHddiTcrfYRovvLmKHQ=;
	b=Jx3do9kFrZ7EbNFTFhAG6XMOXalsz9tQ6pcOXZDuiByq0xeIg2gfL08xbRPwhoyTMcAm
	 NEy1fuOjQymHJpq6I7vPWvcgg0qhH0a6IYlncB8LIUktsk03odYL60cj4xPzZo67g/fCH
	 JAFLxD2miTbpyZZrfDWSrA+pyyq6VF9GAFqrMqtY2IJfUuZ1w+jKHqquY4sIsFjePTfGf
	 7ISUjJSBZ5M1zfkGAli1WmMYzJjB1CMd4NR0v84agCjUxfT/xmtpMDOLj7TEPUJQ53KmK
	 OfgcvqcNGJoM7JUylNnSJiDmYW55QXbqqGjj30FXQfJI84KxEmbmhHnS+f6S8SEreSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ftL9rPR1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="iTnz8/Dx";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF8D9606A687
	for <linux-scsi@vger.kernel.org>; Sat,  2 Jan 2027 14:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF8D9606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ftL9rPR1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iTnz8/Dx
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 702BbwpS3450072
	for <linux-scsi@vger.kernel.org>; Sat, 2 Jan 2027 14:19:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=9GQ7hyQN3pnwIYYjKfDXg7VZQHddiTcrfYRovvLmKHQ=; b=ft
	L9rPR16JcdLLxZmECpeLCI6hKrYgwfiblWS1jNC26Ifi6Ulz7Oab9XbNdccgadWe
	yHQBMmCHQraCzgCW7C6l5VGHSQqPjMh+QbyV152g9RGz1cUr/9MZMQbdLb2Hn8MN
	QEBQOt/Xg+4S2WnVrvsLrmJnT93cQ1pp+411mm74Tcc9Vlwi8G8eTkVGZ+eo7NLS
	RwZPD6SFAMDaGDucM5f3zo2DKtZixb3M8BJSOQf8AP9m5Xv/ESOLbOI8FiyIowMi
	poScZZlmkd2R8AXgyhbj7iAeyPHihJsrvcxs/l6kjgWQssgnU3EpIta5FApJSMHt
	MsyQdowdNMEvmZ6+JgPw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxrtygve8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Sat, 02 Jan 2027 14:19:33 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b92f6a59c0so82077457b3.1
        for <linux-scsi@vger.kernel.org>; Sat, 02 Jan 2027 06:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798899573; x=1799504373; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9GQ7hyQN3pnwIYYjKfDXg7VZQHddiTcrfYRovvLmKHQ=;
        b=iTnz8/DxSfuwuSddN5Dmzu8A/bspJI1ZrNNDJdZoomoY3XJqpufDMMax71W8rdVmIF
         Dzg+wOZTPT8GGyVHHmzwxM7lAog4lUqd5asktQeFwBReOFD8XQZVjsSEa+l/h09IDswX
         LaMwog9hNjjPyNm/5/36cTbjemRoypewKh+EzJO7tRsqvZEr/i1Igonqr91vlG16XHC/
         H22xTqomwYWzOm4g8VyEqeHzMpYz42Qdr+r7gFWXQ+52pIGxtLIqUbPlcDVRasX5s9c+
         vjPp2SZU7a8ZzdH+DHLi6v5wqXAJS2OKjzbJE4BjdOhj8WEr7+sQpNH1svyjR4tbKKrm
         9cVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899573; x=1799504373;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9GQ7hyQN3pnwIYYjKfDXg7VZQHddiTcrfYRovvLmKHQ=;
        b=hRTPHvYSAOd6qeL5X/s7rdtBGQC0BG0WuUlKMxb4tgPB+55tR0UJKlg3DXT2kx/b12
         yYrk15rOAeR8ruDPR7e8zBtssu7ddzRLBf0CUGWrEkv+foA/M2tm/emB9t7RiaIi7o0x
         AbWDUwt1LWIAws0F23zZbBOyjuvUCNQvEJbl5B1EKKWy87TNi8qmaVYWQLDgLJG3vOWh
         cQccT/GkcS0EqIhcXEDw4QSkrFSZUrvXd/3/o52QYeB3by1/cyo0+KgCAO6NJ9pMnsbz
         SeXT7xCmD0DcCTWfEVCe3IUFpnsfldIHJrGNaAZoJ6UWODDklaf9Si5La+qImINpBNer
         l6dg==
X-Forwarded-Encrypted: i=1; AL+hErFxliyzqozduKD4qoM/ky6NT4OaDqh0ccl1K8p3z9OBPqU5W/PgernGgSUxAneG5qHuL5Ngldtl04s0@vger.kernel.org
X-Gm-Message-State: AB4q+uEAsHBvFlyBgyUTE/zKSi0SjigAaDOuig5nnxJnh27HDyLn31jq
	dg85WyjdeE8h12AvmExVmVY8wqNPkQnJM7Xxgz70/cLnpl9Ay+O1ccmWk7r/v017Fwr5l3hX9KV
	WQGpNNIFV7CC0fphddbJzNUoV09NjFDhwj+R3H//HXGiwjaO1JnCCJjMyYVvQjvBd
X-Gm-Gg: AZFdTZce7IqHAtwDTXGya2Zx9B9T/8clI64V6wjUOhAmb/6vsqDzFceKwzFvzN5Fx3d
	Z+oqhhAh5SwbThsg0TwshovMNcnGTzQvfLNk+TGnadcNWigKVG+5COoKEk0DDOlV6wNuvRmzpqb
	C1nRLT5DPcN/Z1XvheGecygaHgznTTgfSJdkKIgdk8jJOmh157cIZRfmt8N+ucunULiWnUv0+1o
	l0uYuBD1rhaN7fnq9bGAb+GYkSbJmaFgSammzeUNq6AXrNKINW2rVTA8pxzrZLINNnTJop2VeeK
	99KQdaVluwf41xvAi0iHKvzO5zTc2Tq8EAY64Nc04JbjoqojRpXp0HH3Ckn0njcsLtDzSAlfEnn
	CaA9jZDDQ3wUmrafcUjB+OcKY2kspX1yvXhxi61e86cvGEI8nDdaBw2/wUgUcPbZbcevk430NLs
	Cbp81pVWHfw01mvPRMF/CtGELgVPKLvHbUq+eL0dvKhfLCGQqPpZqIdQU38w==
X-Received: by 2002:a05:690c:e64c:20b0:8b4:deb1:4b06 with SMTP id 00721157ae682-8b91913c242mr61540027b3.6.1798899573016;
        Sat, 02 Jan 2027 06:19:33 -0800 (PST)
X-Received: by 2002:a05:690c:e64c:20b0:8b4:deb1:4b06 with SMTP id 00721157ae682-8b91913c242mr61539887b3.6.1798899572166;
        Sat, 02 Jan 2027 06:19:32 -0800 (PST)
Received: from [100.117.202.52] (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ecff74sm188521497b3.25.2027.01.02.06.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:19:31 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Nitin Rawat <nitin.rawat@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bart Van Assche <bvanassche@acm.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "Martin K. Petersen" <martin.petersen@oracle.com>,
        linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH V1 0/2] scsi: ufs: ufs-qcom: Fix OCP issue during powerdown
In-Reply-To: <20260531235011.1052706-1-nitin.rawat@oss.qualcomm.com>
References: <20260531235011.1052706-1-nitin.rawat@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 09:19:25 -0500
Message-ID: <179889956532.123160.2820444978738548847@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDA1NiBTYWx0ZWRfX5NykQdvfPpMY
 vYziVhgGDvslxLwX63KjZ0Ru+vxLJ5H8p7nnArAECOp+9ouIzX9RaDRvUp20Pd83YYgfU/yjXoU
 PErMaRLq5/lQKQyjDQVn/XGWFHn5TR7xbfL78D7sQU6spvqmXxRkxUjVtTW0LNKbqGk3SP2OfNa
 rRWZL03fhI3I0jhsKIUDlkoD6dwJShCwvfn6VS4Mt9egPy545qSAj+elmwD6Ivyv1gvSsTraSNm
 An7y45CzVcdWGEGAn22fBrfAWrhSuXDHn6pVRHnxEHWC0pdOPSAJzZ5hmWaHGdWpmdsO5BEbsbV
 KC5jCbcQvuaLbwZOid21GREQHaj3JSOmCQZq0ZGPQKH1NZSCbrzKhpK6NBMynBvraeUo+js2Hlg
 793J79OwkWqdtouhDNHWfAiQRXk+Fyy/3fvnjcZpOqDLMYlNREYM4WUS/y3teqZQeQF0HIlB3Hs
 YHhBKVzlh9U3a3NMKnw==
X-Proofpoint-GUID: 0MYq7LnQDdyoxxRcRWxXLaNwB4O8lXss
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDA1NiBTYWx0ZWRfX43L1zLrKvdJl
 j0NOVdeApmN5j3sa5tbc7w/yn7IEN3/uRsvZFTN42fPb8Lklrzn5AGd4vWqe+4SyjegyaLj636V
 nLO80GFNUwcHRHpLMOMx8hEvhgjMONg=
X-Proofpoint-ORIG-GUID: 0MYq7LnQDdyoxxRcRWxXLaNwB4O8lXss
X-Authority-Analysis: v=2.4 cv=K9W3jCWI c=1 sm=1 tr=0 ts=6b390775 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=6jbKIeu7AAAA:8 a=EUspDBNiAAAA:8 a=7QyMp65xPiEFDMZDzagA:9
 a=WgItmB6HBUc_1uVUp3mg:22 a=-0VUF4iAjVmhXKmeMUOz:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 malwarescore=0 clxscore=1011 phishscore=0
 bulkscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701020056
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

On Mon, Jun 01, 2026 at 05:20:09AM +0530, Nitin Rawat wrote:

[...]

> The 10ms delay fix is insufficient for Micron UFS parts.

Without these two patches the Lemans EVK, which has a Micron part, hangs
on reboot and power-off [1], with them it reboots [2] and powers off [3]
every time.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

[1] https://lava.infra.foundries.io/scheduler/job/742745#L1662
[2] https://lava.infra.foundries.io/scheduler/job/742745#L6458
[3] https://lava.infra.foundries.io/scheduler/job/742745#L15381
