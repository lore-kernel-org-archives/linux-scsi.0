Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299144;
	b=2iH7rJ0PYv8hzyNojtZny8nTq+X2UvDetzNz0qgZAdShVwiHTn1kIpqKygHb02sHSGQW
	 0i4igTyYyNNbVbk+yKwrbKE6nqpUFDosajI1IZGvCGRjhZ+IdsU19akxpAXAfI50314wi
	 Y9J4ASr00e/NcTLxE39gD7Hl4K8zM1mckLSUxn0xqUEc8b99epDI626zJgJPZTUMZ8r0v
	 tuH7ty3wnUJJoe1Nr0xP+aIgpLldpHbc8LDEBl48rz2xzDGfsS7ImNJwt7LFRa3hR1SnA
	 lSSPcKtGw1rRGI9V1Duwlr2nj23a7b7w6+F1hrfjBcKGKHArXkhFd8YNbmIBXFEb+Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299144;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2AHtiiMzWKMBfGMFsrUaO56FxgYw2AJl3FUb/nx38jo=;
	b=dNRTWFqUEYQD+nwAhJgVW0l/IYuJS6dHNf1WW4MU1TVl2OL+rlbBR8vPCbOBaMns9rex
	 mF1eUi4nbs490r6gCHWqy17uib3syxMZgtmnSZAtScZkpWfPygToQlqhozxc/DuW88RLD
	 cl3bIiqy3E2pJShGKKFZxPYoYG93TP+qpREUly13vwd0vjSjCMOi8qpD5qzuLwF+LN/5Y
	 mS+naUgRPG0L/8cDmbURVXo1udJBF4oGkRyzxC9eFSbcsESx9mRtZIXSULLAV/GzcbGwP
	 2+O7lhzB8JgP8hOiqbNnptxb74RyKHn/Sk06xac1vF3qGpGt8Ng65zCK7tap1W8UlmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHfmGqwi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dh95Mfo+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DEC606A332
	for <linux-scsi@vger.kernel.org>; Thu,  3 Dec 2026 11:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DEC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHfmGqwi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dh95Mfo+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGGs13707640
	for <linux-scsi@vger.kernel.org>; Thu, 3 Dec 2026 11:59:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2AHtiiMzWKMBfGMFsrUaO56FxgYw2AJl3FUb/nx38jo=; b=YHfmGqwiN2gRV5EC
	KmqzQCFESACvgfSeYRa6tkI42VptVZw4e19diGv8yZlbVhYbq2Hz912k/ZW5bC6n
	ELhVwrYTbAgdJvliZe6XGrlLfTZW90MjvQYpPiqX79Sze+DWRyJACyd5lIrUKjPE
	nZ7a/87lUEpd8MbmB5MNZqPXo94nXi95o9yJcSUHXQx1R80CDDUuxpMzb51s9Wx+
	/gUzOng7PxuEPs+SnGq7kKZZwv1N/V/mPDeOSs5lGnamGPyZMqfv3PPA8Qpr1I5w
	wFe0SR+ZsHA1X7gHH48wkDP65IJXj68vJ/NzcN88OdClyNInefR81hOSLXjZSDdX
	uZ29xQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5rpdj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 11:59:02 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53635fe2335so21568461cf.3
        for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 03:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299142; x=1796903942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2AHtiiMzWKMBfGMFsrUaO56FxgYw2AJl3FUb/nx38jo=;
        b=dh95Mfo+KG76Udh0vu2VKMnWm9P01u3PXu0ablyvoxi+KD6mHbphgoddd1A8KTwVfO
         UgKGSJi5oB6GG5OsMkrw29jCQImvYB6hzOL+yYA+izZCD8bcXKblpwhb4TU5e7VtFEfP
         FhVnTVetgwDzuFdJp//SIpMhP0RluTBNSShFswIdqEKzM+PiwjZhcCwdiASa+onWDY3Y
         PqqGcY41+diXwY5fGja56AXxvF9FQSJt6ON9BOPzUOvKYg0nMRTwwG7DRGB9vKB1QL2N
         Mx0JeTJtANPjVUL0admQv2ytEkk0jR9VXqHkRmWZMjW+//dyFJbKp0PpSwU8saBS5hob
         DoWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299142; x=1796903942;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2AHtiiMzWKMBfGMFsrUaO56FxgYw2AJl3FUb/nx38jo=;
        b=bT99ytHiJVk3qJ7DIYMabq5NTOUh7SxLAvrs8B9LKdwsRd/e/+jAofO9HzHyXvRK0I
         i3HKVOdtNRREd/ocDgFAwvZsTV9Bmmw+WN2RKMB0KkK7TkRlJIiqP+yjch4VxPwnkeQS
         cKZvMKIs/pFJ4Bl7C2L3RN599dUqnChRY/wc83HN0OtK7Xsl37tcGRVQ83fh6/Ft8U1a
         Mk3J8vGhO3Jbbbk0rBSDTbv29xXV6hUnwGQ4JX8xECZZBhCX/58aFHHYcZprOPbvuiD7
         zHtFPZeX2X3f9m68I+4By9E7nMDc33AMs02oT9R+Hpjg5UTYCMIU+ma8xQxYt8tCFzED
         l5eQ==
X-Forwarded-Encrypted: i=1; AL+hErGAsvjqavilSNMrQw/Hf/xSw0zOYQ49WNdxkWfYDlcsdhkfOsHGLNBiApejfNnUiBCs9SFkCADSksvr@vger.kernel.org
X-Gm-Message-State: APuU4Z9M3SejGpWmjj/s8Uv/k88flSMmoWwu9T/snNNUb0fVYonMBDoV
	UEPsxE4FztnoD0cXK/5R0Ny1GO8vRkfhEE184Pk74/PNy9O40fxl7dcoNLCOGa2hzzfn5+WR1Mu
	1xk9E8tSLStGAle5LI+nk3EOM3aJ1QxCE+rBt5j9hag6gt+LwdvPPQkrS6tzKVqaZ
X-Gm-Gg: AZFdTZdqO7qaFdEYCsMzK4tXEa1u2nXd+1EUCZYMLNbwxS4m69TgjHPzzyT3YAqHuPM
	nIx4KhVOhK/aVim9ovwfos1M6JGlCwSrRED4QRknXWWK3DaIWs46U5+cXOepss8meruDhsBU/uQ
	TqyW2+qlGhEG/NLvVz2oayF5vPq3AD854qTzgMC4of/pOIiz4Yh+XdCx6FpicblSapJam57MLpY
	7bt6apsG11eCzFdCFMtZ2zNOiDhs07h+4z+Hb9EczlvsReIzKsbeI/769Fwa99V4x9GZwj7D6Sr
	8mrni8KyPF/hhOZLYxIV1eUyzexJz0YHLVNqb6Pio7p53RhuBsnK1jd2EG0WZBNh47IWn+qkMTe
	DHJZO7nj5jnCzBOTbJumkmDzn9cj2y3jgnuEeVelge17vUyE8nn1mt6OkE2EpW310HpS0CA==
X-Received: by 2002:a05:622a:e31a:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e2ab58127mr16847361cf.5.1796299141775;
        Thu, 03 Dec 2026 03:59:01 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e2ab58127mr16847141cf.5.1796299141295;
        Thu, 03 Dec 2026 03:59:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae661b3sm1447819166b.16.2026.12.03.03.58.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 03:59:00 -0800 (PST)
Message-ID: <1e91ce1c-3774-4d47-9792-a483a95413c2@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:58:58 +0100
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
Subject: Re: [PATCH 1/3] mmc: sdhci-msm: Enable ICE before enabling crypto
 support
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Eric Biggers <ebiggers@kernel.org>
Cc: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-mmc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-crypto@vger.kernel.org
References: <20261022-qcom_ice_pm_enable-v1-0-f7a84086c651@oss.qualcomm.com>
 <20261022-qcom_ice_pm_enable-v1-1-f7a84086c651@oss.qualcomm.com>
 <20261024182904.GD2553@quark>
 <172229a8-a4c5-4103-a38b-e4cce3f18718@oss.qualcomm.com>
 <20261113035858.GD1742@sol>
 <304e72a9-2def-40c0-9314-0b7413e45e17@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <304e72a9-2def-40c0-9314-0b7413e45e17@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: m08IVpxL0MG0Z3SPHNYUnV7iEvB3S6pa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfX9UBLJL5PLly+
 jUOxYox5uVrzzUZV1iDSlSvHnzL8ymA3t+g0wzimcSBGpqnReqe6Zh9/wv64bDduYiGZOKLwwgy
 O5OKNGj4+qj0bzBUdiPpZKu6v7bPZG8UQCDB0IBiYaPMxgMhq90h0qPuJoMshrbJeM9ogg0OzZ2
 3irBlKuVt8bOcNkY2P3iohThSOHC7rBb+YoZMRg1EyjP9q2r/spqn+FF/7cGjIeYjxuksyNlahQ
 ZvnvFrYVseCTofy8T9jFjhnfUv3uYyqvhOu+6StUQ7MkhqdEdn/BzjhVI37cJYN2iQuP95DW18D
 jJNwJpub/hr8ufEOgeZYUD8Jnd4aDZG70sF514EK9U40mN/92tljR+CXtbt+pfGIvO2MNo5lK4i
 cgRHKQeEqpgGYVhic380b9mElX/OpziBb+RmLqBJkjMRLkqCZR9iZWogFL5aeDr0ub4Mr3qmLNS
 OTwcLDdWVkOyN9Qy74Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfX1SfOVmsQx5hd
 h329nXUuPbM/wYZt/Cg5CaXKNcr+DTQQEVY/dKni0DpQmKomcqYOOK6aP3EivDAddLnA9pg0BZ/
 VVwd4ZTKEsQH72lCRIwhi0NlulvW0SY=
X-Proofpoint-ORIG-GUID: m08IVpxL0MG0Z3SPHNYUnV7iEvB3S6pa
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b115986 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=xHN5GHsA1Xz9UORGGKQA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030047

On 11/16/26 7:57 AM, Kuldeep Singh wrote:
> On 13-11-2026 09:28, Eric Biggers wrote:
>> On Thu, Nov 12, 2026 at 05:00:56PM +0530, Kuldeep Singh wrote:
>>> On 24-10-2026 23:59, Eric Biggers wrote:
>>>> On Thu, Oct 22, 2026 at 03:21:50PM +0530, Kuldeep Singh wrote:
>>>>> Remove ICE enable call from CQE path, since ICE is now enabled
>>>>> during SDHCI crypto initialization only.
>>>
>>> Sorry for delayed response as I was away on vacation for more than
>>> 2weeks and hence couldn't catchup on the thread!!
>>>
>>>>
>>>> This change makes the low-power and "optimization" settings in
>>>> QCOM_ICE_REG_ADVANCED_CONTROL be set only once, during probe.  Is that
>>>> correct?  Those settings never get lost at runtime?
>>>
>>> Yes, the low-power and optimization settings are set once and are
>>> retained over suspend/resume cycle.
>>
>> What about hibernation?  We recently went through this for keyslot
>> reprogramming, and it was established that keyslots need to be
>> reprogrammed after a hibernation image is restored.  See the commit
>> https://git.kernel.org/linus/8b190e9c0b36aac5
>> Doesn't the same apply to qcom_ice_enable()?  If so, this commit breaks
>> ICE upon restoring a hibernation image.
> 
> Ok, I didn't verify hibernation with this change.
> Let me verify and get back with results.

FYI hibernation on qcom is at best a PoC at the moment at the
current ToT

Konrad
