Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070155;
	b=g5LXr14b18IXCa5yqsIL9mTmgzP1i7WbxQqsEX1s/Yu1HXFO3kPx5jGistRbRE09/PfY
	 eIYk9FhkFNCHMrWqtyb4u+GD/ONHe3th5Ro7ydPt9sIcDNX90Chhhn/n6/Bsa8C5LY+8M
	 YZct95pNVvY9MDcg9EnoEvJbhzQEuVPAKlcOP1rd/5rjY2A9RCEYC6kwGySAuetX4CJZB
	 nSafqNGOP3BKAuup/39x6UNI6D3Uly2w/Iy8mD6lRHp6Omw5WoIm7hY0Ee8ecIDIuJ4Kn
	 cIn9hVhOZ7ZNflJ7LCBlRYMHw06CviPSpCMrTxB434CzX6EhSPHR+cHBQ3X52cWP15Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:User-Agent:MIME-Version:Content-Type:
	 X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mLwx76LfsSZ4z2nxtMIvUWH5dfFPBkeVpH1SVXPHX9c=;
	b=C8pvddoy07pGk9HsS5kKCK5xwLfhCY9Zd3hxEkWrCbfoFQeY41yOlgRUmmCtueuACkPD
	 IdxOrZqJTC6Wu1etIOvTB2tMc8sMDparPon228Fi2/78opgFL6M4xwdtOpR9zyOGKI7iJ
	 MJYmObkFdr+OelCzXPD6JDTVMyZ3rkX7+ko1c6sAiN3lrZn9aM260Uygwr0P7UbcelkvN
	 9B/bkEWP+8jKFYiWmNlogtuCkK387jU8f6bS3IZhG/C4IY6mHuclG33JQ4THcllLVRn6c
	 F480pJZXsJPJj27bvoDHKmmO5D/GLkrJxLmspc9+DMd/Jafwm+kw5Xg1IUMx9Xe5vcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=N0Kd9Qkx;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F7E606A31A;
	Mon, 30 Nov 2026 20:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52F7E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=N0Kd9Qkx
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUI4fZD3833916;
	Mon, 30 Nov 2026 20:22:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=mLwx76LfsSZ4z2nxtMIvUWH5dfFPBk
	eVpH1SVXPHX9c=; b=N0Kd9Qkx0QOHHUpwNhtcaa+5TO0V8d3MPvFGyZ3kEUeRbD
	t9DrHYx4PIULsUlshhysU5uDYEXZBpcHk+sPhnB1jN0XPQHRVMf12JVSZEUvwNYZ
	PUyswa9jR8OvIdrqVpEeYxl5mONfRlfou+mGfX6P4cF+Epa5Lp7yETat9BV1/c1v
	w4ZEuiQMVuen11iofWtQjGkSQ0nPvR0m3AYO1tZGUzR7vjlIKw9F6o7rZW2UXvLe
	wBgJSf7HjLmG28It+3VDYDakBiWLeOljbGiGgxvwQx/VRAtY4sx39+8cu2WWHqkW
	NdYdRBMiwJA+AdbBpcbRdgPT2IvUSXawEFvOMb8w==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pku18d5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 20:22:33 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUHog7H3825961;
	Mon, 30 Nov 2026 20:22:33 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j89nveg6f-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 20:22:33 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUKMWmi66847152
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 20:22:32 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B2AB458056;
	Mon, 30 Nov 2026 20:22:32 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9962658064;
	Mon, 30 Nov 2026 20:22:32 +0000 (GMT)
Received: from e (unknown [9.16.46.225])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 30 Nov 2026 20:22:32 +0000 (GMT)
From: Dave Marquardt <davemarq@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Subject: Re: [PATCH v19 02/13] scsi: ibmvfc: fix potential clobbering of rc
 after failed irq setup
In-Reply-To: <sashiko-outbox-231560@kernel.org>
References: <20261124-ibmvfc-fpin-support-v19-0-2aaffe5fe7d2@linux.ibm.com>
	<20261124-ibmvfc-fpin-support-v19-2-2aaffe5fe7d2@linux.ibm.com>
	<sashiko-outbox-231560@kernel.org>
Date: Mon, 30 Nov 2026 14:22:32 -0600
Message-ID: <87wlpuax2v.fsf@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b0ddb09 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=wT9FdQQ6UgA8dMcG-ZUA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4MCBTYWx0ZWRfX18lhbM4l7WFM
 qv8jr6o7OzQRgHpXky356BE8GU4E6I3KOWAt4rBdzPoqLY7N6qIe0XLIyYnepzoRywlsw3Vp+oy
 QOUJQFlp9Ph1HmUF75TnLi1ShnXTzZfRuAw4mC10vxInqpqZXSOkVKxI7xpuQQVzE+rEODC2aYV
 yWijDgK9fNlBGzNvqO2/g9qrEHgoU7Fl8f0m+limUYBkqGvcEIPWIbKhyRh5xTityAm7JghHV8V
 49WJ10z2n6kjzAumj+SVIUl+lPWWZ4i1dk7oLr6zSnY2dr5pio2e/uvMMOD8eDhndXW+7gRaiRG
 YbuR74NXCafjSPXOC25HZif8L95iL790Qmd0lzdQb4RsutCNQ6HYmX3LjZeztB1XX4pF/+R+H5e
 IMKMzFhdrcfNfduCwUp42OjHt74bwAvy2xnpGf4gzLCNQI1PkKYAZHfX+oISQF3F2KYMZ2x8WY3
 JqWXMHkb2CIKtVlrjCA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4MCBTYWx0ZWRfXwqkQyxWATDoq
 RLUnnQyiW3KFuXbK0OZxg1EvM1Ckmg/lIgaYfb5xrjZU8BODeFSSWtk7OFRTJi6xRD174+26dvQ
 VnBQJB3e2xkNzJImKPs2r3ci3i7pATk=
X-Proofpoint-ORIG-GUID: n10ZpFzFjRtMNL5MHfRPUEDHQQ8C0wAO
X-Proofpoint-GUID: n10ZpFzFjRtMNL5MHfRPUEDHQQ8C0wAO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300080

sashiko-bot@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] scsi: ibmvfc: missing Fixes trailer for
>   ibmvfc_register_channel() rc fix
> --
>
> commit 4f416ecd247fc5424d48d287f580eabfe039f889
> Author: Tyrel Datwyler <tyreld@linux.ibm.com>
>
>> scsi: ibmvfc: fix potential clobbering of rc after failed irq setup
>>
>> Fix a variable-shadowing bug in ibmvfc_register_channel() where the
>> irq_failed cleanup loop reused rc for the H_FREE_SUB_CRQ hcall result,
>> clobbering the error code returned to the caller.
>>
>> Introduce hcall_rc for the cleanup loop instead.
>>
>> Signed-off-by: Dave Marquardt <davemarq@linux.ibm.com>
>> Signed-off-by: Tyrel Datwyler <tyreld@linux.ibm.com>
>
> [Severity: Low]
> Since this fixes the H_FREE_SUB_CRQ cleanup assignment in
> ibmvfc_register_channel() that overwrote rc on error, should the commit
> message include:
>
>   Fixes: 0217a272fe13 ("scsi: ibmvfc: Store return code of H_FREE_SUB_CRQ during cleanup")

I agree. I will add this for the v20 series.

-Dave

