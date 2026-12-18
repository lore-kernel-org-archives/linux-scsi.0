Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616177;
	b=tmxEOYha2z2ZJn/3Auoh3rykBf923+fPSrMMs1IFSbHjwe/PZHrMdA0D6zxpw9gdRVcH
	 m32ovYwF7kSs3itxgqKCqS5ck1jpQIzI/qijwAkbSHSI4s6s7pbqHZ9wOvZZ9z3dtMLRx
	 iJseS3f/hcjClMevL3bEKksMzxswSGaEnvukD4dOZelR6iih89DqSy1J4h9BVpymry0hy
	 6UPd5JP7U77+sHy1YZuBs5z+Q/3AjaDbHPuYCAWTbCV+prKzwdHrlilKuBYGuA2fKPDqv
	 Lb9Jdg30hTLifX+YWiTHllsZsXAGD6qPGVRvTDXgyAfILtiH3DfZThCTOAvBNPf7ajA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616177;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
	b=Araf7QR2BmK3+Xsc/Rn05U9753KbEe/e8Jz2XZkjg+7BGAe3mb7aSXZ5/dOfnhc8hx2T
	 OLXOUmMFMk3B5DRymVGpyFbP86RTLTUffVgYPqbjFV4GKxDVa/5spjn8lh8Q1SRVz42We
	 6aJ7z4Lslp3Iw0ZF8jlBzfo37JuBCKgQQndPig/3vGSddLsZ8pK7n4h8JIiYzunmxzVQv
	 e6m0Mglk+/sKylNU6mL131U3O79IUQhBW36rcTTM2956wb0q9o1OSrpUJ5IbUlMTW7HeQ
	 sA8PMJe+VY7oW/hVQVweuGVqNSVIuQHAGIOFBESIO0oZJObgwpOmfPBCns3YO1UftzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723F4606A336
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 723F4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtsqj2659462
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 17:49:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=; b=HLAxnLJOGM8TuE2l
	DGJzrtg1KV5RjtdP+XEdRLIGjH2bjc8gBuczODLymRTe9vLYxiWuHCwmSk7G8fLn
	J2WPVwomUb66exRAfNtfosEYnd0+niyGCEcCrM26TQ/AYgZUP9R53iOze58wBPQK
	+LRdQSnf7mnYNWDTGRI9eSYcCBcupe2mnbzzudMOdN2dtT8noomIU2odDVDiUPFM
	HtGKsy7FrqNklE1N3u1FX2HfZVYD0H37xTU00BOIbIpLKUwIj1Fr+ErP/SdOjp0y
	SNCVOfVFwAid9UbkZd6CDIRGg0rrJENCyZ8XDz27CCnxhPPe4RSF5XlqnQb3qKp5
	I/NwdQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5bj37-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 17:49:36 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so2602093eec.1
        for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 09:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797616176; x=1798220976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=TYCXuc9kfYC46JlXtJwWUxqJBAQmWthzIAXYVFQUQ3R/1+mACvoxm15QSEXFx5RGW6
         qgsAVPNSVldm3PUwn5SKG9AKevTvXSASuEl4TP5xkKDSIluNU52o472cy2r0csjTY/Zb
         wyvejg2JhFJpydxkYDfhyqtiYOyPCUuLriDkSYs6qFxCPEf1UGUPq6iqDAnqRQGsSS9T
         3sexFP6aO+t+4WdRAnBExTYOap7H3zI84vUEYD6J/TLpR/bLx4ZUxXcwoAgigyUWhJ/7
         SJSL4IEBjszMu0WgyUArAfc1rIOJarefr1a+TwFBv602yRy8jbvahGfB4qkZ1WRFRqjm
         v/4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616176; x=1798220976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=cHzqBcsu5iU7UY0uJ52+dzvB724Bf58Ijw9btkq30Bw0GDRSG4+yp+aWa3FQg9XMnB
         MiSA0n6DNPCVHhULr+TP4bPDz76zd+odKHrD0tz+G66vah75DLbNWXHmMJAkoL2uGasl
         mWBTkFiSRh7ShNZxUze3JTMwSkH3OrC7MOTxbyufj8TawkoLudv/SaB5NAY9ukLsn/ON
         Ur/cDfW1gRY/a42QYYTqjhQZy4mYh6R1QASPDx+wOuH14MAwimFoev8VO22n/x755L7w
         X6qRKYn2h3jrP5t69UeFoBOo3QvQJ8k3Y9V4CGVunACHI+GFonuqQYy3pg77izul8hJo
         7b9Q==
X-Forwarded-Encrypted: i=1; AL+hErElLiFVoKupTa0/AZnnupGlTn+TSk6o2qhW5ejE0sNPkI+cUi80IehCcUJOL3lxZCy+BsBHibS+/OBp@vger.kernel.org
X-Gm-Message-State: AB4q+uG7HZOhd7ky8NVG+nL9hGkctakz12cznsl/5Ta3h+lwku1bsFjd
	Fq0LeIpY8ljn/xzqUAZYhqhs+ZQ1sn6pchK+2PE/n2q5LEd1cI70zAMjbo/V8SLWuhcss3KJFVd
	GsW8FYsoU1PAfFxY/d/6Pmko7tkY5eQ08tuI7Wg33Dc/4r9jUh6IxopRgVYkdz9xl
X-Gm-Gg: AZFdTZeYX/F+7wvzXyGdyvYWQSb958XnxeWsg2e13WjFiv5YUnZszD899/Jicl86rSz
	o+BecQYrPamEmXSQ7fvavvwGCdK/zW09Qwkcc1FowWwVD67qVaBMKqxkjfk8IQeR2lnYmzE0Jyp
	HWi864WgRCGtO40XfXVLDk7PGgqaXx2mjChgCOa8KRzrQ81+Xze1ulbQevNXgLmfypw09aCSg6p
	12v8AM7uImCCrSS9pLe0LBFvDtolPbeGJN7wGi5yfch/bP0gM1YFTXroUGv2fjrcShK0nPkMQop
	/YY90/ubywF2L/mPbgvvhHVPaxKO97repVEBq72P5R0B+bhettYoAbPwQQDJl1fTll9rYBwqu/i
	PIMJ9fdJOSCFVhciogdIy5d4HZuUxyMcI/jJ7dUAEpaaOeyD0xusf1AZ5r24mLA0iumuSyW+4ck
	fJalsEltLkcto0rjPUX9AQuf1gSEyTzX+JKw==
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010657eec.28.1797616175937;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010598eec.28.1797616175314;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm33340719eec.10.2026.12.18.09.49.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:49:34 -0800 (PST)
Message-ID: <1f462fa9-4afa-4279-a9ed-3fbcfc1fe54f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:49:32 -0700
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
Subject: Re: [PATCH v4 3/7] PCI: Pass state restoration result to reset_done()
 callbacks
To: Richard Cheng <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net,
        jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com,
        vishal.l.verma@intel.com, djbw@kernel.org,
        karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
        ogabbay@kernel.org, yangxingui@huawei.com,
        James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com,
        linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-crypto@vger.kernel.org, qat-linux@intel.com,
        dmaengine@vger.kernel.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
        linux-wireless@vger.kernel.org, linux-nvme@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-staging@lists.linux.dev,
        kvm@vger.kernel.org, virtualization@lists.linux.dev,
        intel-xe@lists.freedesktop.org, newtonl@nvidia.com,
        kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-4-icheng@nvidia.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261217091617.24097-4-icheng@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX2NB4hIsGs+tw
 I/NqMo5fYJtXex19Uxzue40LwwitTt79fObM9tfYptXpf4n5y7J368QfJHgFbLI5byF0B6JV4MQ
 WlLQQQ9Qyro/scnTkWCxfYA5WLumovyKAVt7jBxd7CzeaEldAxfWukohTRkT56GCjAL2WMPVhkf
 01DmfjhcNihPQJcfnUPIsQozisYgv93LhqsPRNdZIvoG+Lcph+klGzV8ohECCBHXHHKCnitC5lz
 ZsiCOrkIlxu+TIfDnTnOA2jIK/JYydLY2aYEd88ojo1hB95v5cLVppYXKEVoK/AluBopgZeO7Fw
 dY8jVJQIBGvxYPsM0HWSEEYhpK4cadIjMGMTjEmZAFBCtS0pu9c47VXbqQEmjbCe9y5BPCXIn4X
 WdGfqPeHhMR2U1z+b/6ZW8obLVqGMFp/q6xXe/HaemHltf5VDa+yrH8ABE8VFPXzVepkbtpdBAc
 GYWOvvoQX7ZOEMZB6ZQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX/imZJbgtPNFv
 XoGQeUBZeR0SHwurvEP3i0mN7Vt5CQ1YjhEV0dvxN5BUL8N4l34e+Y/OJ+ELO2hfejxP8Qyyhs4
 Ilw2GcTimYNfCys0LzZns2GfJnsYG4c=
X-Proofpoint-ORIG-GUID: aob8GneWnZraLI8Ld-JRjJcERT-GjZRW
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b257230 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=Gq4w8IQdo50gm2Gex1QA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: aob8GneWnZraLI8Ld-JRjJcERT-GjZRW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1011 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180070

On 12/17/2026 2:16 AM, Richard Cheng wrote:
> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index f4c86ac3dcfa..782e776fcc89 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -964,7 +964,7 @@ struct pci_error_handlers {
>   
>   	/* PCI function reset prepare or completed */
>   	void (*reset_prepare)(struct pci_dev *dev);
> -	void (*reset_done)(struct pci_dev *dev);
> +	void (*reset_done)(struct pci_dev *dev, int restore_status);

This needs documentation.  As a consumer of this API in a driver, it is 
unclear to me what restore_status is supposed to be.  What values are 
valid?  What should I do with those values?

The error_detected API has an enum for the parameter, and the enum 
values are described.

 From the changes to qaic, it kind of looks like maybe restore_status is 
a bool, but you've defined it as an int.

Not only should the documentation be here, in code, but I think 
corresponding updates to pci-error-recovery in Documentation are also 
warranted.

I don't think I can properly evaluate the changes you've proposed to the 
driver I maintain without additional information.

-Jeff


