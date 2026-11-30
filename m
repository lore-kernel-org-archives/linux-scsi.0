Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069714;
	b=wVsbcuULaVfUv3y6Vz+LN0yA5YKEjvaHxkpyCwiMJRFFLD6XE7tp+a7Z9nbSNjkR0qQ8
	 ih7ZGNNOlFJMME7HG/BxRt7j2/X01n2bmqftHpPF3qTAYMFBjEThVgJXGlj/RGXFOlNUf
	 6O0yHtNBwJvNAake2EvfA3aJwwFum/6oQMH+GAzOfHYqzevsz6cN+pLg3cWv+fy2dnbW/
	 RSHz3Ur/oAwbb/KpmSGWI8ah8LoB2wX4Loa6P+SsRZ9MifTDc+PkRpzdGHMTwZjnfohzV
	 Jf7DNnDkvoghdpaEhUSo1sv7TTR/SRep+2NHtl/rToNAiWDKaZnYXquU8bg25+wuAVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069714;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:User-Agent:MIME-Version:Content-Type:
	 X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=klZdiPSxoJq+1EYyKvLmOoSGHvcNMRT5YzEq0AUwtX0=;
	b=iI+xvZ5XtsAEVq7PnPwAECoSqShnhFSBXkZn9JKD8LuNcOOpNp8wNDBSwX0lERG0OOlW
	 KEqK45FSIlvPwmRDF3NglqgcXvmiwMCUA6AY0bzyK2Pykof0zcIS2XGvtM8X8P5YlGEJ5
	 D0fVeafGVCmqIzD0UUn/jlV9J4p86Zm1YHNKhZZ/wWSqKQyzCxXCDZHwEGdO8F+hGVeZD
	 KqXY+o2hIPDy82lhZ7rbcaUuVLhiI9ngV3w2YoV+Z82gDRmSMNkC1Hrfk4mznXHGEPlE/
	 X34lju59LEa74M21rF6J0gXHV4m21WWxGcXChVQQYTTuKMDh9bxZfl2Sp1YPvj/FU7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UKTEuMSz;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08506606A325;
	Mon, 30 Nov 2026 20:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08506606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UKTEuMSz
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUI4cMM2201166;
	Mon, 30 Nov 2026 20:15:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=klZdiPSxoJq+1EYyKvLmOoSGHvcNMR
	T5YzEq0AUwtX0=; b=UKTEuMSzC1uweRlSmUxtZIRy2USv8GsK1diyDFsjYnDkh6
	r7D1dWob9TaXgRGDLZr2gybYB/3tQyZzC1kz8Ya/2N3NvLUs4kq5ekQZqRb0fswN
	hqZ7gU5viluGbZVacxiWn6IbSsq1h6Kqd2mK9FqW0bLHfd3Jsu8MVEmnULrmTcE8
	WhsxIw3u2XJYhQ8UGlcivmOU1toRE3lJVX/Uy9CS5bH8SwssHdvF1e/luoy783RX
	k8v1Qz/DNJANhrBHLLdOn3Iemh5xqY8foj9PSDNc1/5VlaATN+GFULM8QmTsTnj7
	HhAi9S2JtBOi8EjBKRTZ9MQB+3D+ibri89g5rqQg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmt1ny0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 20:15:06 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUHoh0Y1755005;
	Mon, 30 Nov 2026 20:15:05 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8a9jxc4b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 20:15:05 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUKF4W867043838
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 20:15:04 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7F9EF58054;
	Mon, 30 Nov 2026 20:15:04 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4DA015805C;
	Mon, 30 Nov 2026 20:15:04 +0000 (GMT)
Received: from e (unknown [9.16.46.225])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 30 Nov 2026 20:15:04 +0000 (GMT)
From: Dave Marquardt <davemarq@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Subject: Re: [PATCH v19 01/13] scsi: ibmvfc: fix IRQ leak and guard
 deregister on channel reg failure
In-Reply-To: <sashiko-outbox-231566@kernel.org>
References: <20261124-ibmvfc-fpin-support-v19-0-2aaffe5fe7d2@linux.ibm.com>
	<20261124-ibmvfc-fpin-support-v19-1-2aaffe5fe7d2@linux.ibm.com>
	<sashiko-outbox-231566@kernel.org>
Date: Mon, 30 Nov 2026 14:15:03 -0600
Message-ID: <871p82cbzs.fsf@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: 2zo1D-OfEftR3x7itwjblb0UORukEkFk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4MCBTYWx0ZWRfX9CWTCs+0wOsr
 cRbDXakknibXfvpKfdBoEd0S55xlYq7SGjSdFiN/gPSBo26M6CfOG38z/uN2BXg0unYxGo3yfKh
 lcBYw7qF3VsoJj0y0QJIPpokJlhWxuRHopTknSl++KcXn6tIwOdW4Lbeo9ZmvL9oktGUPqNahXC
 4fQ56YUtbSRpTdq/F2yYLqwKZdhHCij0we07RRKN/9ylr20YWfxRYJViZxLY1Zozv5QMA6XlPf8
 jvpK0db4kVcT3wSM0gLZyeJoelnshEVtIolOgS8PYVWBP9RHtV9EJK5YfGo5z/qKYLvNJWeTKpe
 XnNL3p5yRZDo8D2a93qUcfrwLzfUJ8nL8RZU9nayrADygbzQis4H/e+xrggMx2YFnUNl/YiPi3n
 9V9mUGj6ipjFsWmF/ApD8gEx/csyN68NWYujBo5aNWD+Q970/JKZTQESON/XExm/aFiJens/wgl
 CSohAXPC2txSUE08v2w==
X-Proofpoint-GUID: 2zo1D-OfEftR3x7itwjblb0UORukEkFk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4MCBTYWx0ZWRfX69VffLqPvu9j
 DB5fTBT4E3Pp+w1QM8g8OBaARrnbiCOttPD1ktSYDGtLArQRcAZbUcjLvY9GuUOFraHnyJI2Z8s
 cHC339+dnmZ2o1wZKy6sJkKnNc0qvtw=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b0dd94a cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=EoMI8XKPw0RigoZnCbIA:9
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
> - [Low] scsi: ibmvfc: missing Fixes trailer for commit 39e461fddff0
> --
>
> commit c52f4fb1ca94991b548f671385702800578be375
> Author: Dave Marquardt <davemarq@linux.ibm.com>
>
>> scsi: ibmvfc: fix IRQ leak and guard deregister on channel reg failure
>>
>> If request_irq() fails during ibmvfc_register_channel(), the error path
>> disposes of the IRQ mapping via irq_dispose_mapping() but leaves scrq->irq
>> populated with the stale virq number. A subsequent call to
>> ibmvfc_deregister_channel() during teardown or reset cleanup then
>> unconditionally invokes free_irq() and irq_dispose_mapping() on the stale
>> IRQ descriptor, triggering kernel warnings.
>>
>> Fix this by:
>> 1. Explicitly setting scrq->irq to 0 after irq_dispose_mapping() in the
>>    ibmvfc_register_channel() error path.
>> 2. Guarding free_irq() and irq_dispose_mapping() with a check for scrq->irq
>>    in ibmvfc_deregister_channel() so unmapped or unregistered queues are
>>    safely skipped.
>>
>> Signed-off-by: Dave Marquardt <davemarq@linux.ibm.com>
>> Acked-by: Tyrel Datwyler <tyreld@linux.ibm.com>
>
> [Severity: Low]
> Should this include a Fixes: tag for the commit that introduced the
> sub-CRQ IRQ mapping and cleanup paths?
>
>   Fixes: 39e461fddff0 ("scsi: ibmvfc: Map/request irq and register Sub-CRQ interrupt handler")

Yes, this will be added for v20.

-Dave
