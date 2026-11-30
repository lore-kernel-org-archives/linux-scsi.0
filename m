Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070677;
	b=2JEBmf6MfVFftsYZ0XkVo43KCbxzji5okcFdFOVAmqfFtLeRhksSNhlQjvUVCsYpE1tR
	 BnJM9lj4kJ2VKAGwnsIvzgVLDS8qAiPZ1lNSbT4ff0RTxK7+16MUuYFoKUSm0bYgcXldd
	 91qM2R5KZwjFp2k21MjCoamiyIK0z4VFRBhBaILzYz4dIdocFZYBgodOdsXwo7cYtg2Ej
	 AZmmKY55GtxVYkBUWz1LCKUUMSZyQXLNBGZXsXeyuozKTq3Hm9mRM1gJH1nlSmyl7fnV3
	 YammsTPRRWG0ABhukGQpOh4ilcAFBdCiqDPC6ElIWri1RuWNEycnf9JGKDtRd028UsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:User-Agent:MIME-Version:Content-Type:
	 X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W8XmV8sq/6HlKNpNDAQDu+oZOPEUNwHa4/OxNB1al0M=;
	b=WSUY5PAcwpTjI60vvSZnAM7w+cOhCFzv1EiKRsOcpceWV2UMKHWp0vU9J6e9y5nNvjdK
	 KMHwcq71r5vvJadQ9hlNOOdMYArnpMK3o1eMwoVgtyd3edOaonLZaHHD0t1c5DTVtTeAj
	 50fefarE548Fcx8Kil/wS/+fzpa9u9DdnWQuJCCFXXAB0w/c40HzRKM4XuCrYVwHbJBhX
	 FRJOQW3RFr7LeHOo8MNuZ1aIraTvystnLk644NBeOdMqQFdbgAGiYJ1XYunO/tZjmthXj
	 bzjZqYkdfThaj1ik8K8HFBIZPoIjKIS5OCLJK/Ed053F4+oRQBPyM1mJSj0q3j4U0CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Lv1c6PYv;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD21606A31A;
	Mon, 30 Nov 2026 20:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD21606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Lv1c6PYv
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUI4aEe2201150;
	Mon, 30 Nov 2026 20:31:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=W8XmV8sq/6HlKNpNDAQDu+oZOPEUNw
	Ha4/OxNB1al0M=; b=Lv1c6PYvwa89M+Hs9G7pwcg5B78wfHvtc2EMTaur/hwLio
	xQQIgt07q/+mNesfPD4Ss4mJDABcXkUIscX06nX3okcNHWYcOeYViOVDTAatQv2c
	P/PnoZkF7wtuVBmYzUFJcd1KN0X37ywbBcl69gS0Lj0aYLnb3wQQD3meSglCVIig
	brZHsm2vVWibhDdeTK7GLlEdEpq3mwPAqkwnZKNj/9uRVIunMhfxRBHhWRehHPsB
	aQ5+knxnw0n0ZcXAR8gzUeac9OIonmIOzubSl7m1og68TKQxgSyRg+MEg1WL4W0G
	eV5JDbrp5+Xgpiy9zSBYRpiY9Uw1vFeMFnDQjXrA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmt1s1m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 20:31:15 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUHonoC3826180;
	Mon, 30 Nov 2026 20:31:14 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j89nvehp2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 20:31:14 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUKVDJE26214976
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 20:31:13 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 88BF758055;
	Mon, 30 Nov 2026 20:31:13 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5782F5804B;
	Mon, 30 Nov 2026 20:31:13 +0000 (GMT)
Received: from e (unknown [9.16.46.225])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 30 Nov 2026 20:31:13 +0000 (GMT)
From: Dave Marquardt <davemarq@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Subject: Re: [PATCH v19 05/13] scsi: ibmvfc: fix resource leaks on partial
 queue allocation failure
In-Reply-To: <sashiko-outbox-231565@kernel.org>
References: <20261124-ibmvfc-fpin-support-v19-0-2aaffe5fe7d2@linux.ibm.com>
	<20261124-ibmvfc-fpin-support-v19-5-2aaffe5fe7d2@linux.ibm.com>
	<sashiko-outbox-231565@kernel.org>
Date: Mon, 30 Nov 2026 14:31:12 -0600
Message-ID: <87ld6aawof.fsf@linux.ibm.com>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: N_HfQKLMp62Q0LNkmjimBH0uXYvQrVcf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4MCBTYWx0ZWRfX2lSAAnlaEVlQ
 bUT1GO2sybWfueNgh5Lfn3XyIy9XgTFBtKD+BuzexVsCTuNM2HjdloKX+fMfZ2THvi9Glbea2O1
 gohePDN+guTJR/MagLu2FnogO03wdoeHf8TyogOc4AAf7LAB9TU0nhQyj/qlS8Oh6VHU59ooolj
 k0NCr+W83k+Vle1Clsd7DHDAqVPtiaci6UNjdv9EYj2i2A0Z+5blhvRDkZrs4AE3FhwB7yclMNk
 AOvOnLg9/h0RpfyRN7MYP6d6xtqDAWk8e6JqEAJna+9hTAZ7+jddMO7mQ+jahTbRLjr2p1Onv09
 +/5P2lYOtoqtgiYuxVHB69UcPqF/qhvgpBG9sPgMBWNSpSgFgJQiu9EeobhlZG1NIEF4qZipulU
 KD2Zf7NATl0HbFs8DfaWbVSi+0FwBo5hy5ekdxDQT5ttdHVSsWwX7i502+N11/lqs4ypFkBsBmq
 k5zmLP7IVGe6QxmS4MA==
X-Proofpoint-GUID: N_HfQKLMp62Q0LNkmjimBH0uXYvQrVcf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4MCBTYWx0ZWRfX62aOchDSmepx
 LLIfzLyLblQvmycI4aa6p3Nj1a3gcAWizpNtfjj3qid7Eino/zBgla9sTror67c12H6nTeesgVY
 VVgLsGINyUkSzKfK+JdGjHKvQ6tUutA=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b0ddd13 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=3cdif2_mS8Bvnu3i4GsA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300080

sashiko-bot@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] scsi: ibmvfc: missing Fixes trailer for ibmvfc_alloc_queue()
>   event pool leak
> --
>
> commit 5a5077e1a8676fb044e914b0ec60aa4bd727eb2d
> Author: Dave Marquardt <davemarq@linux.ibm.com>
>
>> scsi: ibmvfc: fix resource leaks on partial queue allocation failure
>>
>> ibmvfc_alloc_queue() leaks the event pool on both failure paths
>> after ibmvfc_init_event_pool() succeeds: neither the
>> get_zeroed_page() failure path nor the dma_mapping_error() failure
>> path calls ibmvfc_free_event_pool(). No caller compensates, since
>> ibmvfc_init_crq() returns immediately on ibmvfc_alloc_queue()
>> failure, ibmvfc_alloc_channels() only unwinds previously succeeded
>> queues, and ibmvfc_alloc_mem() jumps to a label that does not free
>> the failed queue. Add ibmvfc_free_event_pool() calls on both error
>> paths in ibmvfc_alloc_queue() to close the leak.
>>
>> ibmvfc_free_queue() also unconditionally calls dma_unmap_single()
>> and free_page(), even if the message page was never allocated. In
>> that case msgs.handle and msg_token are both zero/NULL, and calling
>> dma_unmap_single() with address 0 is unsafe on many architectures.
>> Guard dma_unmap_single() and free_page() together under a
>> msgs.handle check.
>>
>> ibmvfc_alloc_queue() releases everything it allocated when it
>> fails, so a queue it failed to allocate must not be passed to
>> ibmvfc_free_queue(): ibmvfc_free_event_pool() does not reset the
>> pool size or pointers, so the stale values would be used again. No
>> caller does this.
>>
>> Signed-off-by: Dave Marquardt <davemarq@linux.ibm.com>
>
> [Severity: Low]
> This fixes the event pool leak introduced when ibmvfc_init_event_pool()
> was moved into ibmvfc_alloc_queue().  Should the commit message include:
>
>   Fixes: 003d91a1393d ("scsi: ibmvfc: Init/free event pool during queue allocation/free")

This will be fixed in v20. Thanks.

-Dave
