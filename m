Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281009;
	b=VdgREGonPU4+sfakqozHGJixow8hhJHposZeJi+NyiDFJz6H+jTt1sFnYnR7x3nuhxkk
	 FpA+1M390gLWhWSJbY0WK4cv4pp8gJABm/CyR0MDD3QCjSKuuypWOs/2v5LoTCAhg67Oz
	 1+pO1lW1dWSxMCsqbbLZVjK/2kVWcMz2fcni625tGF3KOCiHiHFYk73jyJ86Pius1Rhzb
	 HyxgjKX0RhoNK7v2Omo8CrlmURj/GFnz70UJh7S59D9BXuny04dc9O8KahbGgz5isSLqe
	 2Z1O6da99pz/pbBcAaSv+KIYVPjC0dODWtm2FF9yrrTGPADGcOIONENGmyk3YChzdOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281009;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HAFupJ/378r96G1rTGSPqjfiZMi2D3KA/GFhdU26UQQ=;
	b=zo9brw75k909+PTxpyAJNi8rsF1AZr82CByIZUVSQqYgnFXQZ96RLg80xx8buXrzUVlM
	 YeFiGf/y+8XR9rgiYEvn5BQYVGTTH8BZG1tluo3dNwTSNa2rm/VBnzARIzSx0fda9c1V4
	 fAws/3PpRDb9Pkj0oJoI3Ih/5rFQCaIwtDi4k04/Cu4unzfqzcTjrYTeGY1LcmL5rChS6
	 e7YGX9pPbflnNQoppwlCN8Kwe+EPHmTHFITlZsnLiwuh+vFuKDgt9MHGBkNECzsWSWpM5
	 nvpiT+DWRisIXMCd6nW48ZAx0Y0GvE2M7Ft8Eiy8gDb+3UI5sLPxtFTcXJjZwxrvM7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FELVcBmy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ut/blKcM";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9213A606A322
	for <linux-scsi@vger.kernel.org>; Thu,  3 Dec 2026 06:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9213A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FELVcBmy;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ut/blKcM
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kaJs1388679
	for <linux-scsi@vger.kernel.org>; Thu, 3 Dec 2026 06:56:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HAFupJ/378r96G1rTGSPqjfiZMi2D3KA/GFhdU26UQQ=; b=FELVcBmyHeosSp4V
	CXLLywRUvuls8Q2rW+Z15PdOXMR2bjkJhJEWDgxT8ui6on2/XZtKIeFZTaaomXdT
	HKX+0ICwLB36YW1DWcD60qlofz3pIWr3ogTtxwkytbsQVBCG1WDCl6wyqXOhHUzB
	fmEkPSt2YEUCX6h+hvFMa3X2VtYjR6tHUwsxVJoKokEfYvE2Mn1exGXn3yudwkfX
	zcW7Iu+UiYLTIVI+7cgP3dt2m+yUXhbdah30unPRIuHdvpHJZnaqK6r/E8JWpUVN
	/GYRxYQILYsaJXdevohJTKJMszrcbQQBiONmlDtfDCWVMdQiW2KO+ZcwoOLDcfTE
	W8ewAg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f2814c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 06:56:47 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso12036343a91.2
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 22:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796281007; x=1796885807; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HAFupJ/378r96G1rTGSPqjfiZMi2D3KA/GFhdU26UQQ=;
        b=Ut/blKcMrqilSOH65OBKAwT3sBPsUOe+yUTTvflsDHiSx79+vyTnhX1CU0yjeASCu/
         8KLbFnIOooVploe0N6eDbOrzxxYxvOLN2SMg2Uy+H7l8YK6lI0synPovyXZsnbsvT48D
         GKdxeEPLd1Wjv6rWEfIN3lbwXgy0cnlNHB634d2xANI7aiNadgJvDA5Yl1xRr3S9jc/n
         oLF0+e9y2tnMM9uDEjoaIZJ2y/LYwt4UbqtIFhjGIlaTNUqNRp490JnNmkjRGkUc5oQH
         mK9DDoH8YasVD1Hw8cvrOWGkVxBilQRgle+UrF1/1f06FxWWGl6s0Cc9mLGcYH8aomQD
         vN8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281007; x=1796885807;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HAFupJ/378r96G1rTGSPqjfiZMi2D3KA/GFhdU26UQQ=;
        b=b2oYp9Pg2xSH61xVi8Tz1J4TGNIXquWaDQvqjSVY6KQRru1jI5+fnFX1zXEpFOPS6i
         vQMEqU0PG1TELJnR2jYNc6vIYVrPbU9dgg2djJjOfZRlrBi9GUpLkqFldtEGQAe4gtbD
         CsPO6v5p3TdW0jGg2O1AD7TOlCP6V2M1Xh1YxxMIMGpgRB45PILN3H5/H2cwQlm7dl9y
         Cz1FqXZBN627AWN7mb2jV2dO30aJlREIj8M1Zwbo/0e577W7/NWEeS23AlEdPG9eWCIe
         FiU75me/muiGR0gqtAMjc84Gw19hxZSswNTBRGuxfWIgbjw8N9t3DSFEH0JZhpci1p6e
         7a3g==
X-Forwarded-Encrypted: i=1; AL+hErFndFyFvJAlKnB/VDZlIY776/0iBPOFoPYNXaz8r6BFt583TjEnGfk8fE0x1GC2ElJ+XcmCEIKdYRfm@vger.kernel.org
X-Gm-Message-State: APuU4Z/vURU31/DShb7hbp1JL8ZvUwUvz8BxJNiiqB7kbH8JVz3eZQ4L
	6RWDYHfsiWnpMMgO0fouR1+8t4dp77COrZoYLVP+X3L8up6qYx99ZLJQQKgjTv3b++CYbgPLoFZ
	9bzFBNkNs9T4y1rHySpTxZ76tyzADD1GJCfBx1DlSqOmSGkkG/if5wlwM5gu/Gdl2
X-Gm-Gg: AZFdTZfb6D09x47xqNNsf7SDgmxlMFjO3FZtxtDHYg8vXhZDWaH3CvGIwo+KEdb/i5R
	nqOel7EZKRubpVeLeuaFQhBtOf/M7uUqM8daxNKIyVsRad+xq+M1b5t6sHsyBlhTZ71jIPSu6p7
	4gDFXcGAbdkDAgyMfOSs3vrAt/LZVBcszTzJ2P3dgv+TeNq1unmKbt3dfsxYDdeL7YVtUIRVZwh
	GSz1KlSL5ciI8Ojmtxl8vQXELMSYB/QOinFJgDVbNj3z5RUCiMfal1osP8nfkKwuoI3dOT06pzk
	0AWmKawSvCFdF+X3f4iYQbEY6GwlUHSwgVmVBF205eZ7DPJXZRmpc6omNoMgXbATUlbfO8EoVjA
	u5JdEuA2dIBYpY6Bf9MLSRnNAiMVRG1N8/Zf6LMdURe/Li8AMmgqvIsXHEOnuIyN0sHZ4BQkfLu
	MeSAs=
X-Received: by 2002:a17:90a:ec88:b0:3a4:6e84:e7f6 with SMTP id 98e67ed59e1d1-3b41c7b572bmr41494717a91.5.1796281006954;
        Wed, 02 Dec 2026 22:56:46 -0800 (PST)
X-Received: by 2002:a17:90a:ec88:b0:3a4:6e84:e7f6 with SMTP id 98e67ed59e1d1-3b41c7b572bmr41494701a91.5.1796281006456;
        Wed, 02 Dec 2026 22:56:46 -0800 (PST)
Received: from [10.218.43.252] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c79a37b1sm2836570a91.16.2026.12.02.22.56.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 22:56:46 -0800 (PST)
Message-ID: <05cf76c6-756b-45c1-8840-aff46873d688@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:26:17 +0530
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
Subject: Re: [PATCH v2] scsi: ufs: core: Apply PM QoS vote whenever the UFS
 clocks are on
To: Peter Wang <peter.wang@mediatek.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Naveen Kumar Goud Arepalli <quic_narepall@quicinc.com>,
        Bart Van Assche <bvanassche@acm.org>,
        Maramaina Naresh <quic_mnaresh@quicinc.com>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Nitin Rawat
 <quic_nitirawa@quicinc.com>, linux-scsi@vger.kernel.org
References: <20261202104637.1339868-1-manish.pandey@oss.qualcomm.com>
 <20261202104637.1339868-2-manish.pandey@oss.qualcomm.com>
 <a7b3e7cf2b5c2d6a8e0c221666ce25df305a9bf7.camel@mediatek.com>
Content-Language: en-US
From: Manish Pandey <manish.pandey@oss.qualcomm.com>
In-Reply-To: <a7b3e7cf2b5c2d6a8e0c221666ce25df305a9bf7.camel@mediatek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX4J9gY5A+2aEy
 OtxA26pNd0dc6EWTAxOHt55ntolmCUG4vWojD2RbhmD/PmhdXgUHgJstWjnviZt3GOxY5fj2fR6
 4ErkTPVNHwvMAU/I1R5nZcKa+Xf2UN8peius0wXDsXh3yV4EVdER8nmIpHSgG7GzENISS6xIIbc
 8luKLvmkIr53qDKzc4SfVHBu9o/iiDgyHxahlqZX/TvWB4aFheiqpfNcXR1b32ZJjcpvrwZ4D74
 +wnymIhnqZeqUynMREV7jKCz6ejHVtRWO6VvkPPCjTVUtcmFXTrchdPxo0rjLQ1EeshO7kYGnIo
 CmPRL1inSQNFopyXPCdzOAEzie3Fe0vlw9K6AlYtyHrC359XJX+ET8+AkG27GT75qVArxnW3f1l
 DJZ7lxcPC+ZF492hW3Pr1mQ1z7v0Zhl5AYvnK2mjKG5wOjLkXvXK7dH2FbEthf7vtol1Zh0IqWf
 wB9kxn/+mTz0Zs4DI4g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX9O67zommRXcb
 +XD9yd53VaWyznJvNPqBQHDa1edGqIkd6Mo4Q81B5MTQNokHDpHPgLXJrQwNtSk18G2AQd1oeCx
 +igEjI3Ymt5cEvN9lH+FB1M8johU9pA=
X-Proofpoint-ORIG-GUID: qI3aO7SEUkTQihyBCJkGWwFSamk_hTAe
X-Proofpoint-GUID: qI3aO7SEUkTQihyBCJkGWwFSamk_hTAe
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b1112af cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gn5lRo8bvWNmTqLNvLsA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030027

Hi Peter Wang,

On 02-12-2026 18:27, Peter Wang wrote:
> Hi Manish Pandey,
> 
> It is not reasonable.
> If a request may time out without CPU latency QoS support,
> how did it work before patch 2777e73fc154 was added?
On some SoCs, the vote is not just a latency optimization, it
prevents the CPU/GIC power collapse that can drop a UFS completion.

With MCQ + ESI the completion interrupt is a platform-MSI
(ITS-pMSI-...ufshc), i.e. a write to the GIC ITS.
A 0-latency cpu_latency_qos vote keeps the CPUs out of the deep idle 
state in which the GIC is power-collapsed. Without the vote, during 
active UFS I/O the system can enter that deep idle state, and a 
completion MSI then targets a powered-down GIC and is lost/delayed,
so the command may time out. On a failing boot we see exactly:
high ESI queue interrupt counts, and a NOC snapshot with
xm_ufs_mem and gic transactions stuck.

> The CPU latency QoS concept is to speed up IRQ handling.
> It does not mean that without CPU latency QoS support,
> things will become so slow that problems occur.
> So, only in scenarios that need the speedup should the
> driver get the PM QoS.

Agreed with the principle, and the clocks-on scoping already follows it:
the vote is tied to clock gating, so it is held only while the 
controller is active and is dropped after the last request completes, 
when the clocks gate off. It is not held while UFS is idle.

What the patch fixes is that ufshcd_scale_clks() ties the vote to the
gear rather than to activity: it drops the vote on a devfreq scale-down,
even though scaling does not gate the clocks, the controller is still
clocked and can have requests outstanding. A request outstanding at a 
low gear still needs its completion delivered, so dropping the vote 
there removes it in exactly the scenario that needs it, and it is only 
restored on the next scale-up.

So the intent is to scope the vote to "controller active" rather than to
the gear, using clocks-on as the proxy. I'll also expand the commit
message to describe this failure mode so the timeout claim is justified.

Please let me know your suggestion on the same.

Regards
Manish
