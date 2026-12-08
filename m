Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720639;
	b=Z/Cw554SRLHc98GEyzBsH1kX6I9nG4aRLty0kb4ZIfsLAnl0AI7dzzvQiB4tIueemsnl
	 cnjOu0HxfpNKNxKcClIw6KkarGYnXADhqik4LiPkEEZ9Kt/pa/LkkqzS9Wc0QbAkjnjXt
	 3ZyQQxcoWc8L7htHy6y8LHfKDLXFZBTx13ihtiIw00C8dUnP1bDH3/M31TcgJAD7Jojcf
	 d2N4DHTnXimnPPAKMrci47uC0EdDesDooauGmBmYuSkYajAWMS+vKVEufH3Zbqd8pc4Wg
	 iykw14AJtDoTf0W1heJ9sgoEe8jsGxmkHC3XnIBRYJzaQOVyQSXWzG1vqPHg/pQrFOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720639;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=36gFvC8k/1sz/ugj6hBBSkJvD2aI9kEWFD8x2h5UPck=;
	b=QsjXRkebA8MdkSEKPaUO+c5JDEkwBxIcv4ZGuq8gFaZIpJ8WUkoK2DFgn7yFgwyuy3+7
	 ha6cQLG19kQLbyVCrZ1qOcZPod1u5lkdjNLp1L1C+oEc5+rpuU8Nfs6v607jWpfJqFJqf
	 tRh9DUcVydudIiusw9sOe5r6Q1pAlLbgiwJqJLkiHD02PZt03Jy2nOd7NYEwWvRJQ30Xu
	 qKJNwK00egYwOaid7G8wwuD3Amctxn+hJOWOm2YW0cbtFPykdqoLvN0Ehw422qTiUt46D
	 SuFMzUFjg/hTLe5wJgh6V8xeFxaGIdKijLyHoBr2GYfntt+eKVfO6edzg+kuvjM/yIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dpmrb5s5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VysjXxqU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70419606A335
	for <linux-scsi@vger.kernel.org>; Tue,  8 Dec 2026 09:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70419606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dpmrb5s5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VysjXxqU
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886q4Q1745596
	for <linux-scsi@vger.kernel.org>; Tue, 8 Dec 2026 09:03:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	36gFvC8k/1sz/ugj6hBBSkJvD2aI9kEWFD8x2h5UPck=; b=dpmrb5s5NRtxALX3
	s+LD2Mc8fKiiYEDIaJwHrtZqr6mZlgjEiiAY4GU3uT9s+ylFyZ3KKxR9Kq2wibYi
	muKIXJoYkYpnSSIGl0yQ4XXjDgOJSPSEcy/A+VR7I04aPanEn60lGy22AX5LmuVi
	aLpMhsXYazeYaAb80pVw8wLxSRAto1tfzHGTcOn2osWSAeM5SHetm4xnTcX3iACy
	Yk2rz4KUp9Y+5wcPl1GYdThhCNqd2a9kmKkVV5FNNIi/P0uroh9Pufs6X/PAw0sB
	3g+cP1uAw+EEF65XssT5g/hAI7XzTOxL0mgJ0cUD+PcSaRqU2HSdIcPz0HEyTChX
	L1EmXA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3er746-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Tue, 08 Dec 2026 09:03:57 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1535a5474so1622255a12.3
        for <linux-scsi@vger.kernel.org>; Tue, 08 Dec 2026 01:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720636; x=1797325436; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=36gFvC8k/1sz/ugj6hBBSkJvD2aI9kEWFD8x2h5UPck=;
        b=VysjXxqUgHlSFzLpdcW54TSzkODRpUeTVvaTyPYkzvcHmLcPNRRmLXfS3pRC8hQvUC
         8EFI9wbvLJJhbRVFJ+fC/I5o7AYtaqcWQSwFjKEReWawP1fFY0CMN+p5NL8UwupcoKk7
         9m5+XkCAsFLHOpA5kxIVCNB8UI76FQaK08VrQ35GPy0XJLWiVQgITOS+IeqtFqiXJl2A
         UbYuRUF8xkEyygSo8IQOnYCSV4bnsby6PDMqWresgnlQXvXWp08VN8qu15syRAPSc1ay
         GsZVEH26FcYXf8pjE9H3SUgygrdAdFnpJxVHVQ+7CnKGF9HeYVa/p46pR3EsWNaUP6Uc
         pipw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720636; x=1797325436;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=36gFvC8k/1sz/ugj6hBBSkJvD2aI9kEWFD8x2h5UPck=;
        b=UNAi/SF736iMWgUNAJw57y/lm8FicPhinqYg1mpTWBB0j2HL8lsGDtLYTo5qUgtYpH
         TlkyVXlOQEpM3UnKTIhEVRGz3VWHn2kffegw1T0uWzXL+1bZzSs0tR0MMdpUC80cW88l
         kq2mlpA9TF0pqTRRdBO4imTu22ix7buCNBic/MyS4emEuqz4FgBTAl8PFzXb/XM7I1fy
         iK0iucWAvmNdiG7QaiiZB3m+fMyuawn1DelcuIQzzOS9ruv9uvaNvdloCb9bNzUoQwIW
         vpTVZUYC/Y3pB4l0ApP2bOPcJ8tZIJKy1zzgnBf5wDfMKztTP784JVQyhHpDBEqK6MP1
         f/HA==
X-Forwarded-Encrypted: i=1; AL+hErGPh+fqDseRoSNJOKqtwTBvFpZmJ1RYTRRPBE6xipHJuFqhwBzLAG+eB3/WAVQXtDeGmYYv+9aogASx@vger.kernel.org
X-Gm-Message-State: AB4q+uHl/RbUJ/QaVeqxA4DrlebM7s5qifnBGTAeRGi1Ro+lmmAuEoFN
	z5qqVYgsXCq7LI5CUdOY9zYXwYHFzrMtLpRugnpRwp819rXSOj931ux+1q0XzF65TcDndU8FTsP
	7WLuH8+/pzcBqxLzJtYLwfOnQZ9VDleFnKsQ2GureevAVRUuvvuwxDLbjpEH9zPvL
X-Gm-Gg: AZFdTZefkrzrvu9bACLRFBVDeojqQff+0rY2j6fqCkgOoLfGg9xXu+aKG99GYhvawa4
	owMMdDVHPw4SSVTAr+6yiTkAj0uNRrvuEE+bbCasqnvJnFreyILR5yVXTXc297xHCmzgvJLXDJu
	oZ49SfogPqMUALx3wwGsOw/hPWnrMEGNaUmpZxJQJ/zx8xnf4EKhhzTZW4obEXjLVoVud8HRSba
	NnphJX8CVmCGh5OdVpO3dp79z+hfv6HPnFtG4RA4sH74jfva8DhtF3PD+uQXvsyp0uvSVKYS9Dn
	dNz5It2JJEIS1rt0VtRdmfh+91+cvWiYuW/HVSIRgx06hJ+UhUPnKzqNapIT5xQIqLTXvHKd77e
	i/qAMZvzbha9grtEp1nzpSaCvVWaEygY9+ZgnvaSaYDUG5RInopRqFVqzfuRQzeDkknOoCCJGTG
	ww6ic=
X-Received: by 2002:a17:90b:3983:b0:3a6:e99b:bbdb with SMTP id 98e67ed59e1d1-3b5e0697d30mr12820060a91.50.1796720636037;
        Tue, 08 Dec 2026 01:03:56 -0800 (PST)
X-Received: by 2002:a17:90b:3983:b0:3a6:e99b:bbdb with SMTP id 98e67ed59e1d1-3b5e0697d30mr12820032a91.50.1796720635568;
        Tue, 08 Dec 2026 01:03:55 -0800 (PST)
Received: from [10.218.31.125] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bda8dfesm3144386a91.9.2026.12.08.01.03.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:03:55 -0800 (PST)
Message-ID: <d7ca4c6b-e829-42bd-abde-78c90e2d1216@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 14:33:48 +0530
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
Subject: Re: [PATCH v3 0/6] ICE: Enable runtime PM support and fixes
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen"
 <mkp@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: As9W0-BxdUUBElP3x9jwkmwbKhjj2NUG
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17c7fd cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=jNo4SiIz331UeuKwWMIA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX0dDJ/LJCsPab
 xiREEALcSZSNwsLfM6nPd+zUi7EcaaRvLK+o85lHX/bAEAd+QNVq0kUzVHyiya6XiVtiuaJaNq7
 jwRCCSz6AyfaRETNgEjtQ87el69mItM=
X-Proofpoint-ORIG-GUID: As9W0-BxdUUBElP3x9jwkmwbKhjj2NUG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXwHPj+CCHZWIq
 R9RBBNx9g1eDmeRRmihEYVURjjYhnOccDJq2XDecqIml7gC3NFKNnWILGxgPwnSObDhjVobUYV3
 Q5Yv6uVrhgEUOUjqeI3GxgBQS7vsgn47CNUvFWsyCKbxdWAzCZZArCxlEHJU4x7+AMt2gZGAYp6
 nIi1xthg+hOq33TvnqZR6i1kdaLQu+1nmfJJsjmmluJrdBEKRbWSHce9c1CAhN6jTECEDtSAADM
 mgERa+9y4h79rtV442623i4OUtQoHuhz9TpeSlv6rYk8HqOYcKCMPDrNwKrE5gDSHX4JPwiBfkH
 l/zoIN7nZXCIlijgYWTmXwtXOvTRRkpohGdQF8/16/dIQVpPCtM9v6j/Ix6KhmV+v0RFSRCPxpA
 FecmBQWfI6F27P2FY5hzQlS9RJR4Emq4g9CsvVvFsw97Ghh6aa0yL8zBHuS5pZP+qjG5hrD8F3g
 grMHQxPmVxP2cVV8LBg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On 03-12-2026 17:52, Kuldeep Singh wrote:
> This series fixes ICE initialization sequence where ICE is modeled as a
> standalone device and referenced by storage controllers through
> qcom,ice.
> 
> Currently, ICE driver enables clocks during probe and keeps them
> prepared after probe completes. This keeps the ICE clock voted and
> hence, any key programming call from blk-crypto succeed even when
> storage driver don't have valid ice instance.
> 
> Add runtime PM for ice and link with storage consumer so that PM core
> will take care of calling ice suspend/resume sequence. Post that there
> will be no consumers of exported ice resume/suspend APIs and hence, drop
> them too.
> 
> While implementing runtime PM on ice, I noticed couple of other issues
> like core clk left enabled on failures of iface clock enablement, and
> require polling to complete hwkm bist tests. Make these fixes along-with
> this series.
> 
> The sequencing bug i noticed in initial versions is fixed with
> device_link_add as ice clocks are necessarily on when storage is runtime
> active.
> 
> =====================
> Merge strategy
> =====================
> There are fixes in storage drivers(sdhci-msm.c and ufs-qcom.c) alongwith
> ice driver so better to merge from soc tree with ACK from relevant
> maintainers.
> 
> Validation:
> - Standard and wrapped keys
> - Hibernation sequence
> 
> Tested on shikra-evk, kodiak rb3-gen2 and sm8750-mtp.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

Hi,

I am noticing ice is becoming difficult to maintain/support 2
implementations i.e legacy and "qcom,ice" standalone.

As per current behavior:
(1): For legacy ice,
1. ice clocks are controlled by storage consumer.
2. With CONFIG_PM=y, storage suspend/resume inherently calls ice
suspend/resume.
3. With CONFIG_PM=n, ice clocks are always enabled.
4. ufs/sdhc ice is part of storage DT node itself and hence, enabled as
per ufs/sdhc enablement status.

(2): For standalone implementation(i.e qcom,ice):
1. ice platform owns the instance and provide to storage consumer on
request(devm_of_qcom_ice_get)
2. With CONFIG_PM=y, storage consumer controls ice suspend/resume.
3. With CONFIG_PM=n, ice clocks are always on after probe
4. For UFS only board and sdhc_ice being enabled default, keeps sdhc_ice
clocks always on after probe too running into power compliance failures.

Introducing runtime PM in ice for standalone(2.4 mainly) in this series
is breaking legacy implementation(check sashiko comments) and keeping
two implementations for ice and *managing* them is becoming a burden.

I see 2 options to fix 2.4(which is imposing the major challenge):
1. Selectively enable qcom_ice instance for ufs/sdhc in board dts rather
than making ice default available for both storages.
2. Drop legacy implementation and adapt qcom,ice implementation in DT
and keep driver changes to support legacy ice for backward compatibility.

1 in above is quick to implement and was already proposed here too[1]
but suggestion was to keep ice enable default and disable clocks after
probe.

To achieve 2 in above, it's one time effort to migrate existing legacy
ice DT users to standalone implementation but will make life easier and
have same implementation for all the ice consumers.
If not missing any caveat considering backward compatibility(old dtb +
new kernel, new kernel+new dtb), then I'd prefer option 2 otherwise
option 1 is straightforward.

Any thoughts?

[1]
https://lore.kernel.org/linux-arm-msm/20260629-ice_emmc_support-v8-0-1a26e1717b85@oss.qualcomm.com/

-- 
Regards
Kuldeep

