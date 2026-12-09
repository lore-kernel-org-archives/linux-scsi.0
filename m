Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831164;
	b=xYbj03MWDPDJmgI7ka5KUSavow9MQi8U4sT90qjKkG+6Jo8Ijt4y/ZC2oMNH9N13QSSX
	 y/5JKLgVJ9aFhzTrB9VX8gJ4SOkWTfHo4UZXFrbGEkAkeIADBP2VlgXKy+D0thYmr27rL
	 PWGS9+UauIdYhYUcEDhDYilMwWiTH/dKJSEh8KpIml12EHmsuelo0j8A0WWOstsGy2vFy
	 DOXlRF/DPKmfM6Vu9bP4zekXqAxVTFm5QXYLe7IpdvZruhSR0EaMguJFxMly/NNFyK6MV
	 omtRZn/FWQbUp0fQwOPnTeE8BffXDRxmg9yWNWyAMQ5CHJ+6RpEZYPliATzOiju08iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831164;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
	b=cus88RUFAuEioSJcoN+W1AEeH6sGmI+Dva5aTuYLmqIoFJCJ4qlD/982HcNDEKrMXH65
	 vww0gpBoQR0GiJcnIDHVq03/gg63rRoNM1oogBkXQksfrh4jiH2xlCTo2FX2g50DlPd9z
	 Cd3yrnbZZpkanHisQkM6lkrCaGmXCim0PPfgxhdYwiSpLZzBcBPqVx7+Qj+zy52OxnU2W
	 kip/3MTxnVsftYv2cgBkuNDP5qOby+fDK1kYyzBZR6HLWEBuq2aqAd3+xZL6WaTgbgxsO
	 AnS+6vQpWrfdYjx1k7XXlZFFnCJfRVp9iBnCMYHKamg6oPp0fFehEI4DZ/8+zdsnPOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XymdgO54;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MT38cNjd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D31606A31D
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 15:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55D31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XymdgO54;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MT38cNjd
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASl0j3088596
	for <linux-scsi@vger.kernel.org>; Wed, 9 Dec 2026 15:46:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=sxTGXALZJ7JENmVnMdzvft1K
	sGl7ybtEKAf6b74A10o=; b=XymdgO54A2+aPhbf6f90dxTk4IREm5Rs+uEjKdBV
	uUDgyzx+FBjcQ/ReTCIu1JutkB6onyiYTvJgUf0rfQyMZ82t3q9MUfSz8C/2fcOF
	8b52XlamnutyPWFuPDFLUDjlIoj+jduKz9hE44RqflW2pFOUdJTEsoYupoPdfcpY
	hlQqft0S68MsXO/NB/lt3fj4dJ1Km97Umb0H20oOfOHPbOujbWL8pPMhipO756s+
	LaoO326TgrDGuk1KSGYw4WEpmR4KvA7698tzLW4AQvYWlfBtpHYITUujYAkdUnPN
	Ymv80L6Qh5KPRg+z6hUowHVoyQmsEDfQlbefPlhDbua8Eg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173te2h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 09 Dec 2026 15:46:03 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5363b06bcb2so21893971cf.2
        for <linux-scsi@vger.kernel.org>; Wed, 09 Dec 2026 07:46:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831143; x=1797435943; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
        b=MT38cNjdvT6hSISAwCcRv6knB3zfd3zh6OzQ8e2dbZSGPMhFwMuxPE6Q9s7xiiBDyT
         2yclPeoPArM/6V4HdgbdocHfSuKwvfDhcw2tVU5HO8gXr3N2w+Gl0JfRTstYoVJZqvg0
         qr4P5LnPGst570oSm/lcrMKI7YKoLhC0jXVLYy7AWHH8jnDU9jbVV8pxweybIyOXZ1jS
         lSQud1xCM1yHayw7HSr5wT4DY85atMfx2Tpsqqskp/tMGwquuuQVhzxgxThDJQcaDBr2
         qaZ+A65LbG1gBOjoYbqOvTqkJSBhsw+LPIePWREix6KX52eukdzMMG/jdSFEZeDnGLc3
         mfpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831143; x=1797435943;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
        b=rgQ7NJxWsVhLhszdQJZZ4ntp5lY4XN1Zfm5dA9gw/nzFoLVMEZON09yUunoLnZUdLm
         BdW7PUTXMOcrJvSxvysQvD7pTXJ9F+gGlXz12z4QgtFBcYGKUTZC3i+07I98bC1+ZNyQ
         tbJkhPxc4dSUVYqP1uPB4Ask70+T3yn49piYDCHgtK9O+JjWgcGBmeLIvKt8LCUwa42y
         bAb4xtgAKrSj9ENAf1uebyY7bKNA7Cf/QN7xEYApohwneYCoeXOalncKp4Uj+nmp3yb8
         BREeQaodw2ZI1n1X96qXKXiFbhPwJOVVqANvrw8jMoBO4gQ3QnIzFOVHT6yFB9tfATF2
         PzxQ==
X-Forwarded-Encrypted: i=1; AL+hErG+SvdMy8gkikBTpyvmXkIM7pfIM2cjC0ATUQbRATGY3FJYuudRSqilo9sRS7RFfbVTSN5kshWG/Rig@vger.kernel.org
X-Gm-Message-State: AB4q+uGyYtutuFH444X2CSmx0Z+7tXvrwWbbW04wCDpTqYBBRd/drp2T
	Xz4UACzqJ6ehduTZwhZPY1lr32WELGW2uxrqsQGMXFUNUm90/0G77tfltVKSdxSc2mVwz9OPXBK
	XsES8Es90bwwXLXUrzjYu3Uc9CV7cE9wpko0YOrDtxJMK64nIOlIrTUvClVJ/RY7Y
X-Gm-Gg: AZFdTZdndpX3/hOLq9ow9OLry8PPzDOZdMJ4yQAXuBWHW6RKppMWqBM+IWqq/O7oBVM
	Nqhna1KApAEqwfNG2C8g+oRmXfBLj1w9ygO3xJs+ARGEDXVXxd/UEDQvsKiO9Hl/F4n8oJsMDcO
	6Fg9QiVe5vJzQuSNNx58Klm/CbsNDbzTdUtRCuhifGPxtyA5+8uD1f/65xBStmcV6hQNyq7MaW4
	qs9ha09vm8vML81131W4xGVJRfz2DChqRk59i0rPdJ/FYF4piTzCvK8Lnjbb946+0C+gr2FTi9V
	/JtN0Xawke4TwkYaK/WQEnHntm1THvtJkJAdhJOSHB4cZpicS1/9LhUkqX14shoLjUrWPpXmjK6
	U9lSlYKQYma7pw95LrLP9ky1nZQ7UBX7GKo0jbAEMd5GL+BQ3qGahAdDgZrYl1QteRJir
X-Received: by 2002:a05:622a:408b:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55e7da50926mr41900181cf.46.1796831142480;
        Wed, 09 Dec 2026 07:45:42 -0800 (PST)
X-Received: by 2002:a05:622a:408b:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55e7da50926mr41899291cf.46.1796831141874;
        Wed, 09 Dec 2026 07:45:41 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:2e9d:5648:516b:2d75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed0bfd8sm51769655e9.0.2026.12.09.07.45.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:45:41 -0800 (PST)
Date: Wed, 9 Dec 2026 16:45:38 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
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
        Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 07/12] dt-bindings: thermal: qcom-tsens: Document the
 Halliday Temperature Sensor
Message-ID: <axl3oiFRf6zPAylk@mai.linaro.org>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
 <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
X-Proofpoint-GUID: SMpC0Kj29QwewKQsIypYHYLOl_HELE4C
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b1977bb cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=FpJZ3zaJYtZe58H0xY4A:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX3HkL1gYC9zd9
 RB5CfcOxPQ5FINwX0/6FCqWjfBGsklbKy2JLg8dBRTDibOb9MQFgghRvJHhuH6qF021X9X1gJBd
 S4ABSYAxnRqVmq+xmJNhmzM5bcPndKY=
X-Proofpoint-ORIG-GUID: SMpC0Kj29QwewKQsIypYHYLOl_HELE4C
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX0WyDepQxc4LP
 /dKPEGjG1Zoe0A/5ZsBYlgG2W/vNFgT3l4fZ4tk49PwTa4f65paukUujMiyxnmAkExazN6S2KAO
 GsHJadft2jys9rD5u8RUWPSz+I7flNNDwbDQLlYk7AoVr9boLHntfbIalpnqsUBf7zsU5pf4u5H
 WAAbp8Iklk6NlAV9msFXDEObNHgQS4ivz36fQGHDEI9g5k0GbTLldKLGaM+JLbY/hvUtYpuFQgM
 9fO0cyhrmmJPhw+sHxqmge6zUyYHMFGHw0hxv20fXiCxd8vUXVWc2RaMI92Zh+uH1xb1/66Kae4
 +nOO9mQZIop2xmHJU/VcfYtbf+ExuFof6hAwiY71G183gDBf7GVTVXBVGmA5pGcm6dpeG1xteqT
 593FFLwJSoj5lBDxa8WtEn/JjZi5YWu+I7+9uxmvp9bDjDsn0uoNL7U5Gz5R3JndNwk0mSgrJXd
 OaQni1HEgmpHVCqyASQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090058

On Mon, Nov 30, 2026 at 01:46:21PM +0000, Stanislav Aleksandrov wrote:
> Document the Temperature Sensor (TSENS) on the Qualcomm Halliday SoC.
> 
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
> ---

Applied, thanks
