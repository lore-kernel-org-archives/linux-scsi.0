Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825866;
	b=ZqWtEglqS2ehsd7UTkXz7dhM3QGg79/UDvAGNnvzzAPtmxkCu4yabmf65maT+j4WRuYj
	 Me7PSSyNsedKUUZwtx0HkZS5nawjTPJEjQzdE17bIeBpz18bxKt28zMvaMLt2DknQpFO/
	 j9sbezoeqAentSvw2bsvurijVdxDDSE3XV7sqFJ0ZzB+PNGuhUJ1u21gGa5sFKAZYaelL
	 ZdZQdJuIIm+d921kJo5f3HNOgRDyv9ZzPUhkv55ZnevMXM9gs4AujfZKt65c/rPZ6s1EM
	 F0zI3DQsuVAqgtp3x3/EOZNiw6k9XSxomwTTmM0tE//WjYBgyCYcOiviOzWXHy/4K1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825866;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
	b=lEA06HpOgPmagt6gvNkLZ3dUbL1chnP699xzAE8GRPE4ieChAMlLm799qrHkkbXpINbi
	 qaKsIMP4cs+AVwKtIV9fogJxeBuycFol5aylCnEDz+pZ8CpCA8A+tCbfFanUNbAfkRShz
	 /nQqt1FF0y06aQXp3eH2FwKFEXVBEXzikCJFxqJM4W76iNBuoI5FsfCfCcrrRnoZ4sQAN
	 C3wHavzeun9OjvXtQL84rPxE0tU7tFc4XPdv+BUpMRtGRBIgi60oxebzJLPFbXY+DQF3/
	 rE0ugsfjHJGHmwZLweut3kt2+Mg/XXyBKlsBRRwVvQt+9Y3uJXd38zQOwTyMJ3tngJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XreYaFUo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkB45cax;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B82606A334
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 14:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12B82606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XreYaFUo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkB45cax
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASUnb3665882
	for <linux-scsi@vger.kernel.org>; Wed, 9 Dec 2026 14:17:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=; b=XreYaFUoZo2nTUE2
	X6CQhW3Na7l42QQBltiyUlmLJP1lsnfoJyHeGTmkgo4Aw6KPAyNZ5hjJY/cxyL4S
	zSWPo/tvl2DddmRInwBb2ELOTO3N+525GRjTthxlAYKDwm7FE0zu84IPa/VDrh2a
	KDoewPdrwY69BtX+d/vyCvew0WD7L5665nLBHfn32WDV9IvoApIPgSWjJPMV6pFu
	NJVwf9lgi/WakASlyW+lhq0vxyqAl9mw4+mQKyA76mN7nWR5hNqDN0cu6nRsHvi4
	4ke6vv3GWco2v3qR7k5AQy5BLLd+C+y2mbFJE6eeYA80KJJVTDJd00D6VKJMzeUc
	IVkH9w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9aayxv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 09 Dec 2026 14:17:44 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949664eec1fso24300185a.0
        for <linux-scsi@vger.kernel.org>; Wed, 09 Dec 2026 06:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825864; x=1797430664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
        b=PkB45caxPY+bALIZ3uEALEqWyexUPjg5dkF1zVJZ7DZJE29PJ+EOhBg+QXYEV+CLoM
         XAC9JmjrT7+opjXE27jHZIjUQkxQSymfcA1DyecUz/exyJAwaVgSn8+1+eOABqI4AG8Y
         7pdR3DPVQ98bxqeSmmQOLkaq1B3TLI5hAx/xywYnBI9SwtC/mcxlV3tMbWwmeP0sNfsW
         wHJIiBbiLKVDbXN6A8S2Lr6e+1ZkK/AffEZr6cGSq5wgDNLHnYLcVwaLixg11GblvMe1
         CQWnnABeGj2qd0Pb9dKmS/XVahfK7coVNs4xsZ7x2CAxNoWp48FoWQVS31kHJGn1xf7c
         PzYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825864; x=1797430664;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
        b=V7gSykKGiCUfnJ9j+0VZXFs0Vgv4H5OGigyvOcEsETGiL8GI9UHKqvZKIou/RfkZXx
         ubyL2Ni4Dru9QhK9dtdvAScReztmWJOgfVXhCXpuj6KxkU0ZX20jS9ZmOSpOsd1BmBWR
         ZMkFdSzZ0/3JXq4cq85itybpX+SbJdTz1w3htD2RNXSwf1s4XGA7GVLl/sVTrd0z0l4U
         2K1o4k+86bGG+usjFle+59VqQXtjY1I24nSVl0889Jh8En2mFiorQMk+qo9agYXUU7nG
         zeAAl6zmCKgoHM3krtvthh5H2/flK/UlsrupbM1xdzD6fkEBCClD2YdQSb1n4PxkWcYc
         eg6w==
X-Forwarded-Encrypted: i=1; AL+hErGBx1kG2wj/+B+7/JTTctIi8jm6sx4ROKaXVwx3s0Z2p9JOSJgepJtk+mfDlDayUicDihUUpSsN5/Zc@vger.kernel.org
X-Gm-Message-State: APuU4Z/hKiYHG3BQa6ZBUplr0l1rFzWMPObJv6eR8sgI6+88s6uip2GY
	+C28YKpuptQv7ETDb1MDkpZCwYiL8EhM5NFMf7Lnk+7veLt3DTVmq/RCqWXQ5sztVBHkNJ7y3rA
	/hZUXYUTJXVON0t7ipuXT+pwhFF/bNbJPUb4AmruRypZzDMod4NJfrAtQRxKHrMek
X-Gm-Gg: AZFdTZcWd5bVsFrgx1HCKTib/whIy3mmuCfGzumxJOIyVd7cHvJmvstVmfT/FKkHPjH
	8Ae7T30gqC5XLeTkw0d2q+Cv2pTUGTq3uyLCx7CUZaWNaaXjfGIsQZqmEBPSTwTPhPkHsaBwv3O
	T1Yp/10ohMNX1kW7jVOAX02I8lqzuo+iUJQreGvpThVoQ1NV3xhyuaDRE1mB/OtE4YUcFCL9LZ5
	6e9BUD5I6GdCRS1oNrFMV+kl+dbDWeGmfmN4sQgKpBABRezI27WiCadPqbJQ4Ul+mv5PonU9uJb
	eo404sWcDmcs5yepqA+v84dtxn0o2EBsV5FWzaKQQhd8xuwDPSwrhH/F2oRUwEiD7ljdgsqUIU6
	R4LWk5FgmOIUJr7c34oNYZPijavMUYOLJ/I1OSGZFeZjfecrvBWNdjnKSJAhHIV2j8m6Jbw==
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr213751585a.2.1796825863748;
        Wed, 09 Dec 2026 06:17:43 -0800 (PST)
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr213741085a.2.1796825863013;
        Wed, 09 Dec 2026 06:17:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66643cb3sm753076a12.19.2026.12.09.06.17.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:17:42 -0800 (PST)
Message-ID: <c582ba72-ba2d-42ff-b490-14307bf7ef9b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:17:37 +0100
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
Subject: Re: [PATCH v4 12/12] arm64: dts: qcom: Add Samsung Galaxy XR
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
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
 <20261130-halliday-dts-v4-12-8bd36ef89b74@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-halliday-dts-v4-12-8bd36ef89b74@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196308 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=G_JuVXCT-qYIM7piWUEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: fMbrODL6LrGELw-eQcn-nnefP4CM4ReH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX+VNdgFqPnO1P
 XPtWa/mtt+85vSNdtCKB3X9X8PaLBgzoRzy8HhKpDd2KmBQ4ayph+iTPXPfGwD0CxzTvcqSfs4E
 wW9PGq9kS+S4iyaeW+kxCOO0qzJPDBulCuValiVAzbjpK2b9kmdL4KSeOyZnitGVnqTLiBdxTxn
 q33a5BbGmdhEa2DO6TrxsY9dIDVcuXX2cTcXThTI7M2zHWXVjfPwJb4k4RBzmEHDOb+GC1HEgSF
 gu1q5iLteu57PNQMGo8ttOwzGrTAgIGgfrcvB+Z75kGA4sziNiMYnbc0wpPwTFpieknIPrB9mYp
 cSokmCbIDRGi3Lp8OZqaiRHN/vTF01EgC9TfQ5vTeMyOGoRGXYn/jLjKAasAUzIz/tn+EIXjBYj
 Bab2NSTQ6numFXQKJ/nVUfWMGSDGv+re/IElEq5xkERzUJe9lcSLFJev5KrwaMyZGtvFyA1j76O
 hVClWhrgueZQBfjdEeA==
X-Proofpoint-GUID: fMbrODL6LrGELw-eQcn-nnefP4CM4ReH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX2QPmIuOVPNab
 6pOGDek3AEHbQjYdQJXS5U6X6tDD/iNl007ar/WA/G8ixQ6VcqrJ8aL471vby58s8mLRZyW9X7Q
 2LU7yvh6lU6By3vdqyJ5vJ/0kbWwDjw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090053

On 11/30/26 2:46 PM, Stanislav Aleksandrov wrote:
> Add the device tree for the Samsung Galaxy XR headset, which is based on
> the Qualcomm Halliday SoC (SXR2250P).
> 
> Supported so far: the PMICs and their regulators, the power and volume
> down keys, USB in high-speed peripheral mode and UFS storage.
> 
> The vendor firmware has separate device trees for rev22 and rev25.
> They differ in hardware that is not described here yet: the display
> panels, their supplies and the DMIC drive strength. So the two .dts
> files only set the compatible for now, and the rest is in
> halliday-samsung-xrvst2.dtsi.
> 
> Tested on a headset with board id 24, which gets rev22. The rev25 one
> is not tested on hardware.
> 
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
> ---
> +++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts
> @@ -0,0 +1,12 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
> + */
> +
> +/dts-v1/;
> +
> +#include "halliday-samsung-xrvst2.dtsi"
> +
> +/ {
> +	compatible = "samsung,xrvst2-rev22", "samsung,xrvst2", "qcom,halliday";

In case you need to resend for other reasons, 'model' is usually
kept together with compatible in the ultimate .dts file, as a
convention. Perhaps sticking a "(rev 22)" at the end could be
useful, up to you

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
