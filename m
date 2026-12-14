Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269118;
	b=Wv41uWqYlQYNk6+e03d+SwSuk3DS9GXXTFW4gSRnbY03c67FcNmr4EkGzYR9ZUQTuBm4
	 IymRp/kaaZwek4pYRgsGSVuo1UqxZ26MHIKffPZgB77lA+mUBWfvvUphEHmX12VSvS7y7
	 94oRsWEq+0FOgtymtuqG78kxg+fjM0EAgV/vbGD8RUFHB3f9YyWf5RxKIQjFKqLtNRvrZ
	 /BvjPrbQ87/veC4Slkt+zL97Lzj4hEq9JetX8X2BxZXYFdRnqxvPop25jGfRoICK3JV9k
	 DUQMXsNX+2i+JKMYcvMkLm0dHiy4GzL503Xz3qdlkim/MmcFQJ9y89z0qN816TjvHHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269118;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5GsqZloX0uN7Hf2+5uoLpXrvhfzQXsyL8f9PYYXuJD4=;
	b=sjTE6W5tkxyYyW5C7s2QGcuY85raTb1QTGmEc8YLonpOah306QSBfwJaziHM8ZcM9D9k
	 jas5Wq1OlJIdcHnUOetYJR5803cVGG9gAVD/7/nTIJE7oD3GAZRaZrG29tdH4uXDIeb2r
	 OwFscLz5NVqJZV5OEA+sEwkNupgKujmHyUh6FiolhYA22fMLgUe/ws/MAPSA8wL8V6Znb
	 gIuaJpUXlLpIL3+ZRLBu/KCHMfd2P4SOEKeT8JEViznVkVk0qCC2L7pJjVfg+WCLiDTIR
	 qrcYa10M7X3K8BQkhcFKBTPvMEpME8L2wjHWdpXTDXAA8YrWBy46mRqUgVah3OdZu3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FI1YYGgZ;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9AC606A32D
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 17:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E9AC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FI1YYGgZ
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGUMwc860167;
	Mon, 14 Dec 2026 17:24:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=5GsqZl
	oX0uN7Hf2+5uoLpXrvhfzQXsyL8f9PYYXuJD4=; b=FI1YYGgZrpTOyRFAzUGz0v
	+n4edts6CJTHYGQ/XCyPOayF1BYvJITbEPkFmCRLBJXsQujcSVL92SZTBh/jkKWD
	UPwOL9ai+VxPiw1XlEBs2Trv8lkQJYWd6MUdrVPhHKb93g8SpH68RCWz8qqtMLdC
	IgyU/PB+wSohR76eR2D+sCXPQD/Fv8T3uDDIGv+48UmFa7JA4kB5FJgLbN6eB7QC
	9ka8lA0I+mLbUAtPVNUHkcdC7coyytCMa3KCtOfM0RNunZKEO003TbN0aKc3H+GM
	5y8nIa4KJh4XMTIAwnOYqSz0qbJU51Gz4YKv+w9ocnS3+0q9GeM5BLr0THdcuUbw
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfj32e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 17:24:58 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGJYZ82587903;
	Mon, 14 Dec 2026 17:24:58 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjnwq0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 17:24:58 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEHOuUZ55968078
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 17:24:56 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7FE4A58054;
	Mon, 14 Dec 2026 17:24:56 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5CC4D5805C;
	Mon, 14 Dec 2026 17:24:55 +0000 (GMT)
Received: from [9.61.46.60] (unknown [9.61.46.60])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 17:24:55 +0000 (GMT)
Message-ID: <e9fe43fe-ceec-4655-af66-12580eebfa20@linux.ibm.com>
Date: Mon, 14 Dec 2026 09:24:54 -0800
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
Subject: Re: [PATCH] scsi: ibmvfc: restrict trace attribute to root
To: Raman Singh <raman13@linux.ibm.com>,
        "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        Christophe Leroy <chleroy@kernel.org>,
        Ritesh Harjani
 <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org
References: <20261209114744.281053-1-raman13@linux.ibm.com>
Content-Language: en-US
From: Tyrel Datwyler <tyreld@linux.ibm.com>
In-Reply-To: <20261209114744.281053-1-raman13@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: rzKmI6f50LTOZxJUAyEnxGF_700wT49f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX7BF6h08TuV8d
 eXzf0exv5w6HFm6gKItrcTBiMSsdkmaQsASUEsGSuAheGkqzD2wLSQrZE8XzXNmAbwMLDKpGWO4
 6UBzX8Ds0jrLU9EOJo4VMomACWqT0QM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX0RKbMh9m2F1h
 I13bh4Xts1+6v07z0BJmAl81ru8oTu1e52dtqYprooItdyA4TEsjO2NRVpKkxkg/JlXueHqPnhl
 Z+sy3kE9Rku9j7oi9K18vTdJk4kcVc7f3vI2A6elLAP1LOTvTUhyJItpnAOq0G5S3TUw3iWnJ99
 KqKJ+HqyB3PSNLh8ZSU8YfSiwv8EGHK7QbiGSdIg27Ht8grPLQ7SRgk8x11Xva8QiWH8IffrjU5
 ZlHi4JaZBopTf5d3E/JMkzsSlEwkD0EeFBJ2bVxF4CKF9OL3xufY37tSHvTq7912eWG6BeZLRsd
 PoXnK9pLbadtwNl9wDIyZmjUGx8vQ/81uRsNbuCefQf/DfCcoQwRh1JIonVMz0HTsKC7aCog1W0
 E0QNafKMPR7qV7Kl/tVLQmzhPRUi+QbN2xsbug9uMKuWgCxn0AMyT/1rwOyaiIP3N4fNOd4JzW8
 F9U4tuyKpnAYvcu+bnA==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b20266a cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=3wlks7jEU9PkpOD9rnEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 4tJxoXnqHR3IoT5mHxUnIGpoXW8dDkBT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140067

On 12/9/26 3:47 AM, Raman Singh wrote:
> The ibmvfc driver exposes its internal trace buffer through the sysfs
> binary attribute /sys/class/scsi_host/host*/trace. The attribute is
> created with mode S_IRUGO (0444), so any local user can read it.
> 
> Each entry in the buffer is a struct ibmvfc_trace_entry, and the first
> member at offset 0 is the raw struct ibmvfc_event *evt pointer. Reading
> the file therefore hands unprivileged users 64-bit kernel virtual
> addresses. Disclosing these addresses weakens KASLR and makes other
> kernel exploits easier.
> 
> This can be reproduced by reading the file as an unprivileged user:
> 
>   $ stat -c "%a" /sys/class/scsi_host/host*/trace
>   444
>   $ su -s /bin/sh nobody -c "head -c 16 /sys/class/scsi_host/host1/trace"
>   <binary data containing kernel pointers>
> 
> The trace buffer is a debugging aid meant for developers and
> administrators, so there is no need for unprivileged access.
> 
> Change the mode of ibmvfc_trace_attr from S_IRUGO to 0400 (S_IRUSR) so
> that only root can read it. With this change the read above fails with
> "Permission denied".
> 
> Tested-by: Maram Srimannarayana Murthy <msmurthy@linux.ibm.com>
> Signed-off-by: Raman Singh <raman13@linux.ibm.com>
Acked-by: Tyrel Datwyler <tyreld@linux.ibm.com>
