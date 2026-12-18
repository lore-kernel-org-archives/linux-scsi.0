Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616777;
	b=k3pNmlD4l8raPiU9oK4RjOTgjupBdpiZhS//vwAT86V1+alBz9KWq/TFPTMSvqZYNx1+
	 /zabHc8RQiM+DPWUmW5bimzS/suL/Ij3zz6MNT9ogHYjJk0Pu2N75cGRInWDb6SdUY1pI
	 mVDiBcGczQwui4qsns93MM2/H1hyx3geGW+D5CBhAf3s1EoZDolnTtuxp/R5RgVgrdsU/
	 etulCYJ5C8EI/abWTnABrS/dCnWWyPlQQ3YBJG3WvSzvRRXG7XsXVrHSTIRz4Pi0IM4SQ
	 2hmtpeFChtr2loUKwYV/ngcEcV7w+QBTh2EWZJJmH/Ke3Xevdtdsa/tjh9LWGJHOFqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616777;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Lzm8g59h9+ss6DfiFJSJod6gI/Fi+zmFJ7GQM4kyZo0=;
	b=MIHe0KJI6571TeJ+2LVCSEo5c44LgTZTswjUx88h/poN1px+rP57FFSFjXPU7DXcVTMq
	 5Eq9jI1u1rCrnccAzEEOdE9pKYPYtGew8ORtP433PU8yho8VCUqKj5TA+iR2XfWbwicWG
	 m44gsmN1WJwJnxKNYogp7GnJ5FBvQEqqvVukajL3sO35TzHedF55RHPm+gLswi7CnMDeO
	 TGJY2WRvqW49Kd1h4I8aQq6NnRjCi/0sXoH2uK7rA8XVdyPnfuDhHIlJBPb793ewj84vO
	 BPZHVmwPWBLVnMh29ysx5KsvDPaWVY6xywO7jILcEEhAkFAs0342NenFX4y2tMYEk3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GpSlyIFu;
	arc=none smtp.remote-ip=91.218.175.69
Received: from mta0.migadu.com (out-69.mta0.migadu.com [91.218.175.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27090606A32F
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 17:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27090606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GpSlyIFu
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=OrS3VedfIzrh+hRmP2qMOna+CHcIqDOrb6DzN2BFhQk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797616775; v=1; x=1798221575;
 b=GpSlyIFuyUXrx/WeeDauRaOhb2USEDr9pPs4tc8Soqv/UtiqlG44XPlWryWN+S8ZizIRtMyI
 6NJE7gKfoazb/x/W7OvYU715o78Xych/v8EMd0y3U7X0mWnFEUyzfL68ATbLUarNEVIoCKguilb
 hzexa0M6oWJKXgx/FZAPCeQA=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 950c0f1b3ef7b07c;
	Fri, 18 Dec 2026 17:59:35 +0000
X-Mizu-Trace-ID: 950c0f1b3ef7b07c
X-Migadu-Flow: FLOW_OUT
Message-ID: <7cbaaad7-903b-4e50-8465-4d18bc7577ed@linux.dev>
Date: Fri, 18 Dec 2026 17:59:32 +0000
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
Subject: Re: [LSF/MM/BPF TOPIC] How to move forward with the NVMe/SCSI
 multipathing integration
To: Hannes Reinecke <hare@suse.de>,
 "lsf-pc@lists.linux-foundation.org" <lsf-pc@lists.linux-foundation.org>,
 John Garry <john.g.garry@oracle.com>
Cc: "linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>,
 "linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>
References: <cfebe59c-0dee-4af0-8970-3f66e43ff135@suse.de>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <cfebe59c-0dee-4af0-8970-3f66e43ff135@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 09:56, Hannes Reinecke wrote:
> Hi all,
> 
> John Garry has put a lot of effort in implementing native SCSI 
> multipathing:
> https://lore.kernel.org/linux-nvme/20261108204733.557995-1- 
> john.garry@linux.dev/

Note that this series is now in the mkp-scsi 7.5/scsi-queue

My next challenge is to deal with the sashiko issues - the bulk of the 
reported issues are concerned with the scsi_mpath_dev vs scsi_device 
lifetime. And then ALUA support is also waiting.

However, as far as I am concerned, further contributions are welcome.

> 
> The overall idea was to implement native SCSI multipathing such
> that eventually SCSI and NVMe multipathing could be merged.

The idea was to have a common library (supporting both SCSI and NVMe). I 
then felt that it was too much of a barrier to have all this merged 
initially, so libmultipath is just used by SCSI now.

> 
> But response to that patchset has been ... muted.
> 
> I would like to discuss if SCSI native multipathing is something
> we as a community would want to do, or whether the current dm-based
> approach is 'good enough'.
> 
Cheers,
John
