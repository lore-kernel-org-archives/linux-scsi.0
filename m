Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025070;
	b=OzhEdlg66uO+D4vsz1vploOcZUtPKuUAOj8y5l2JvHzsXm+Cqq/Uz79k7vsOqBylCaQm
	 QukktUoj4yaJO4W9u7P4bg47N4Oskb/Mswl71csiIpczwhEOnTXgqJr33mmZ/RKNsHpyL
	 dUo1hq5WYHdnZJV1rUJOyQoy6kbKmJW2/slVm5h3YYr8pE44NW37cnlFkveqs41Z6HdZ+
	 hdyzKTxsn6BZ5BfP3ghOvcpS6h7HwjgqyB30wcrqsBlOpHo3rEnmxhOvJE5MqaObcOiBP
	 ukETTuk0AjNXDUNWgMyViRZeeI8x0PIT6dBt5c/2xjAgXFKmEfR21L2p2X1xtsVtPng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025070;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=aF0oFym8lcEKKsemc47Vo2k4V1j0Iet5nMV+N8+zz4k=;
	b=ORk0eX7QIja0OBKKx2gcM4GnU+InQaNe1rST8Wz3m6V5S8Hagk8x0GMLXFLBlWF1a7eL
	 3E8XGQY7syUqsVBKDVBqHa01IvyJhkA2lpa1G5WfImxMS4Tw9V3GtfIVLkjQPeshWnaqj
	 IaeEXyd4L8gl6oHvrg4yYRLh0PIhGVZsZzNW+27PZGjJ3a0CpOMVOC11MfpHgtAxxBUtc
	 rQCWooz9GReI95YG5HMzmZ95BGbDO72koXHh1uYTRJYVZpLStImG9AUNTFuBM6+qkvFpk
	 klMXDTx5TwGYy441GbdqdFw/cfzQps8/a6lGPmV6U1Its625GKYiiJLE2DZRDo1jEzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EMVgTXtf;
	arc=none smtp.remote-ip=95.215.58.176
Received: from mta1.migadu.com (out-176.mta1.migadu.com [95.215.58.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32666606A31C
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 07:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32666606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EMVgTXtf
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=l2QE1Rb8kWaHrL9OBD2GioBTNM2T+baA+jAWZfV9pTE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796025067; v=1; x=1796629867;
 b=EMVgTXtf9V8Twr0R8czTDXBjLx3Z6VXKCZ9Y3n6QMnkgvznBaoDluHj2TQejMKgYiU2QCKSi
 upZ51YF90ISoaGPuZN13ZXwKIrih30CKfog3F3J+82+PTZ2BPM4iUp/Qv3hnvHU71sf2YnADFtM
 fZ+tINCImBdCdheN7DDO63r0=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 31706eac55f0a316;
	Mon, 30 Nov 2026 07:51:07 +0000
X-Mizu-Trace-ID: 31706eac55f0a316
X-Migadu-Flow: FLOW_OUT
Message-ID: <2958ecde-6424-4d30-83f3-5856a3885e26@linux.dev>
Date: Mon, 30 Nov 2026 07:51:06 +0000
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
Subject: Re: [PATCH v3] scsi: core: Clear cmd->flags for terminal queuing
 error
To: Bart Van Assche <bvanassche@acm.org>,
 James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: linux-scsi@vger.kernel.org
References: <20261129185549.98746-1-john.garry@linux.dev>
 <be338d88-3e9a-4019-b4ae-193ab36868c3@acm.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <be338d88-3e9a-4019-b4ae-193ab36868c3@acm.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/29/26 21:30, Bart Van Assche wrote:
> On 11/29/26 10:55 AM, John Garry wrote:
>> Fixes: 64104f703212f ("scsi: Call scsi_initialize_rq() for filesystem 
>> requests")
> This patch relies on scsi_cleanup_rq() clearing cmd->flags, which was
> added in commit 54bebe46871d ("scsi: core: Clear flags for scsi_cmnd
> that did not complete"). Because 54bebe46871d cites Fixes: 4abafdc4360d
> (v5.16), it was backported to 6.1+ stable trees but not to 5.15.y. If
> this patch is backported to 5.15.y without 54bebe46871d, it will apply
> without clearing cmd->flags.
> 
> Please add a Cc: stable@vger.kernel.org tag noting either # 6.1+ or the
> prerequisite commit 54bebe46871d if 5.15 is still targeted.

Fine, I'll mark this one as stable for 6.1 and further backport can be 
done for earlier
