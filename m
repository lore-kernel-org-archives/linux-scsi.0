Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619840;
	b=FV/ptdAtOTFkqEmwMo160KZgn1y4k6STXV/tBVxwpo3TXY54NloGV48c5rvsgMIwO9mn
	 GaQJntJgCFOXI5MkB2TETIggdVRtPEaav0goMisQiWJKo+utZ/RfKbrcwBLTN9V/WpiUW
	 slc7+/1nk9s+QNsbRBPYWm3okhi7AX0bCrUVutJSXvONhXtYQDyOxQ+zqSnmC+4olwcGR
	 +IApjR+V82jbtX0G9Dc8xX6zraoach5ddxYrslVtm5W7+mBkoc+xrmXoLJM79MeQS6Gwh
	 /waY1dTAQvbPLt6pwmasXiRVum7qpEwNRY16N74dpYdU+TzZXQhYtR2NAk4EJAVhVug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Tt9pFkQKyYBajK8guQNog+CELN3hsJWBdVZ5GnhvO1Q=;
	b=t+7lXPfwPq6FTNV2BhSpxVb3poTYRenm4n8ViqCJKNQwfyFcOrMKqds2UlkJDhd3IkpX
	 ncfhpHzjJkt7Y/yF7TXtiW+MD6tykE0ku8nD4mAZMRql13aZlYxehx0lhJC36bFUWT/Fk
	 hvFiV6RQcJkvI4RUlntoJkM6y8staW1yx5iXu23NrtXpK3Vn5p7UmgW7xkvn7t6i5EVwl
	 U/8eDICG6q9nXzCUiW/Elc4Qe3Cbi142J/8rLndE+/FJ9LKISRGJSWTzqARzwAzA3boBz
	 Whv3ZHKL9h+iSUZ4sUKX+FZPEAJrMjgXiBrxXDpcS2oOg2aHiCINqZewChIVNqvqSEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nBnH1mW8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="kmYbMG/b";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D779606A321
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 05:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D779606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nBnH1mW8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kmYbMG/b
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746VHK4167189
	for <linux-scsi@vger.kernel.org>; Mon, 7 Dec 2026 05:03:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Tt9pFkQKyYBajK8guQNog+CELN3hsJWBdVZ5GnhvO1Q=; b=nBnH1mW83GHQAolE
	C4yYV9CcbyTpIPFkKrJSn8zvWxvmRFdnmSyeSiq1cfVzizlqxLanySKZlyNqKhZy
	2AyT1JXU4C0PYCdwBt34kUlxXvJUqVv3QjZDb9tE5HEcCMU3oQXQZWoge6eQghuh
	7cMInKpCt9AodF7B4DCmQNUlgtUOR4VteRxPih906xrQss4y4zyiyF5QBgs4engo
	E/JCumonRjq1gCl2ls9XGGuRdtKF6fHh/Yn7DKzDZn5j/s+vnHAzM/9jBfrqYwOM
	7pqvWfMPPb6/IlVpAFN50lbpZAELZbF6n5xRF7QiA681aMSxrHFx/zx8boPHNKct
	K8hKdw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr5gwk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Mon, 07 Dec 2026 05:03:59 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b574438300so3543207a91.3
        for <linux-scsi@vger.kernel.org>; Sun, 06 Dec 2026 21:03:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619838; x=1797224638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tt9pFkQKyYBajK8guQNog+CELN3hsJWBdVZ5GnhvO1Q=;
        b=kmYbMG/bb3+KP8jdD0hJsvPyUha1yjvmczXMzDmTjb6cwyDesvhKHsRiiO3UnZur+1
         k4z5QIiLIB8VrHcKcBJdmiSy8ZxJNUrY7oDkvx3RXppHj4v7X/SLmrU6ABOUVv4TQta+
         ttKnpW+SPGPJW7RgI/fkWB3eKoA5eAYz0+vuLdTwP6H2ZM9rBMsi97OGARcjyDAKBQ0j
         6C9ORoMQvAjIN7mA87AS/bpKkPIcn7sSvM3h9yfmrgy9M1phCcpAmDc/sS4PDmZU5Wfl
         VR9UPT/a/J2e1039OjmJN3Ukl55MEE9VrooKS1bBHcH0Clsx4Quz86T8uTTZ4mjjHB3N
         72qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619838; x=1797224638;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tt9pFkQKyYBajK8guQNog+CELN3hsJWBdVZ5GnhvO1Q=;
        b=MZlK31drGUTWOkzr7NHLuc4b7MnLritH6pKztK3YVNdUnM90W5b5GGYqltr2bdQReL
         91eLIqTKD1HAzi744nEDbSJS1VSOQRFzflJZwJxMIluuVuxEt8JTg0hduyhwozfVJ00C
         1I667VRbLY2mMp8AvUV6Nl6vcWKzOcbysAO7uIHSfCMLezLhJOaxefzWiPkx6Ky2rf/r
         a6dWzm6DJCLs39y1OeFwX23W8oetutY9rbo5dPnBjykFTrginQnRMMdu1DPYDMIL97Ms
         PMSZxYq+O20mlqLaRd1rnbwVSXDuWcsawLVHeqY+zlx0mdPzW4ijH6k+AQcb6kXar6sH
         DM3Q==
X-Forwarded-Encrypted: i=1; AL+hErE96UZiDcOwvUqu9JoLXujzKEkI2vYTpB1PiICcNAY549VJPJ9d+rGQBvtXgoo63jvF8zfKkfxQ+mC4@vger.kernel.org
X-Gm-Message-State: AB4q+uGg37FwJkxcmnFoUxN898m1m03G55C5oa7uNSDeTOdf/2D7YogG
	Zkf0im6xeI0W04tvcJ73cHy9glqwFzelzcQyFq08pl9npXb/p+Rqf0VfydrUbsJfR4l0DztmcWr
	wK8dhqryhOla+LnzZwNfALjmHgI47u2AQhbDmTrnOfmUvilOG0TkTw+Ah+/qIkiHAdk0tm9gd
X-Gm-Gg: AZFdTZdIEEDpBtvQMbIV4Rd5ZLtaVF5MeSsUJYsjrpVm2K+NF7SZT13FV8Rqpgskuvx
	C3S+lK/F9nCD+NMTNuVHyD6ZT0TxcoyiRhfBCGQy97Exo8h2DXdDU3Y5la0TkCWjRZkuBueh3kl
	qNt4HOjnUCQXo41RtDp4IKnmD7osbnwzEsjVZ7gdr6WxEbFJksIFeQVF993LtcoisshmRJATuWP
	8KGld6qhJNfgD5Puim+cxkX8zfOOCMICtiRmdnP4zx/7l8ZH4HxxgSyHy8ZOdS2kYymZYL98vX3
	cSDWjkENclSeRfbfdjTmSIp/2RPgSJ8zGNgs7aKfoMUSHtEIMAFMh3ndZnCZkRN8qJU4Iv1gM9q
	9MDASqNUc4bk6IVp6mQ78TyCRxjQAU6QfGU9RAZklim1AxXqTZ8i+8TDFT6dptX+tdKUQdcDzna
	iw5A==
X-Received: by 2002:a17:90a:fc46:b0:3b5:4ce7:33de with SMTP id 98e67ed59e1d1-3b5e06a6562mr8106305a91.64.1796619837729;
        Sun, 06 Dec 2026 21:03:57 -0800 (PST)
X-Received: by 2002:a17:90a:fc46:b0:3b5:4ce7:33de with SMTP id 98e67ed59e1d1-3b5e06a6562mr8106278a91.64.1796619837135;
        Sun, 06 Dec 2026 21:03:57 -0800 (PST)
Received: from [10.218.31.125] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc36965sm14897776a91.8.2026.12.06.21.03.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 21:03:56 -0800 (PST)
Message-ID: <87c1959f-d905-4b92-929d-a3c7800c0f5f@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:33:50 +0530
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
Subject: Re: [PATCH v3 3/6] soc: qcom: ice: Fix error path on resume failures
To: sashiko-reviews@lists.linux.dev, Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen"
 <mkp@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-scsi@vger.kernel.org
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
 <20261203-qcom_ice_pm_enable-v3-3-86f79ce468b5@oss.qualcomm.com>
 <sashiko-outbox-247774@kernel.org>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-247774@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: T5hc36Bk3p0Ym87a8DJB9SDcPtWKo_1J
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b163e3f cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=8CMTvC2XaUfbMiJWqPUA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX31CnZvqfrf4G
 5QW4vyuHXFM6C4grjYeTjUcgHKoSwWh++j6ywCGj0Xkicq/zsTmP//mY5tPX2cnYf8/UDXbk+IJ
 KNFVZXSltyEHOrNoDZ+N8FYITU9M5dijMSCq9YlBJrvA5UjcJVVqVdnFxVpeQRVmgTw3qWbMyWl
 zfXEh68CXH4UmqV7JZC/+NQPlA5ko6PEp7U6Y1vLeRiMaZ/UlULcjE1gcehDvExIKb7JL3MTO5v
 Sq59ugiuRCvBH4FSRcR1gMCQTYtWzodhazISRzkjgMMvH+QU1ovEDfhyTihHGmOFu4iQKPb/Yzz
 3S3gyQ1JQ8XYyzscPRxF+Mag1xieSwIjIMK2zjUliG5HEhuP1828eIdUcw+gzythckFN0GZ2CfP
 4QPn1AJgE5RftI2A05KIgNZhikXO5ck+8e1iDVU2xDtJHO72o4b6sGCz/8Rsn4clzKDJM+jyHmF
 gB7FFCiBRYYgTKTd9dQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXzt7FdAw572+M
 hr5bb1RVSVq8o2cPPKARk5h7L5P5lLVp9Zy8ECll3lZr20aNxE3j1sqhvCjd9UmA4ay1QEWHUn5
 /9IiC04amky+th0kIIY2DMEw9OBUPpQ=
X-Proofpoint-GUID: T5hc36Bk3p0Ym87a8DJB9SDcPtWKo_1J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011

>>  	qcom_ice_hwkm_init(ice);
>> -	return qcom_ice_wait_bist_status(ice);
>> +
>> +	err = qcom_ice_wait_bist_status(ice);
>> +	if (err) {
>> +		ice->hwkm_init_complete = false;
>> +		qcom_ice_disable_clocks(ice);
>> +		return err;
>> +	}
> 
> [Severity: High]
> Does this fail to compile because qcom_ice_disable_clocks() is not defined
> yet?
> 
> At this commit, qcom_ice_disable_clocks() is neither declared nor defined
> anywhere in the tree, which breaks builds with
> CONFIG_QCOM_INLINE_CRYPTO_ENGINE enabled and breaks git bisect.  The helper
> is only introduced later in the series by commit "soc: qcom: ice: Add runtime
> PM support".
Ahh my bad, let me fix bisectibility issue in next rev.

-- 
Regards
Kuldeep

