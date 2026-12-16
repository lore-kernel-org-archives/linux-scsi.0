Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438843;
	b=aYwnTAGDVsAlfncdnI2LohbKXBJM3sFxPT16vpX1tEVJ29YMo3WMU/b2ohLVUyZ9z2rR
	 8R9dUG7u1WRsPbbdMxFVKuZxpKvXQSmnEWfpWan0gJEKdNf9Apd1nfefgYvEQu0RO/ZjQ
	 pyy6gwO9jyStcp0bhU2W+1kV6jTVueiH4/PdnZwGVR48w4/eevqH0dnMRds/yP5WnBF4T
	 ZpnkTJCUqRySaUsP+I+l//arjF46SQ4ECy5zyB/tP7hYxiFGG72OB5OW73oQ4K7aQaOVD
	 N1+HlA9Nq/5qf7qfeFzDdESlMLRS9msaSocwfwSEejYO9e+pKXc+gGubObeYy7oVnEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=oKyuMdZteLz5V5+uq29xyjjDDT6b3OnISwWigGVEsKs=;
	b=kt7bbRRc2yVIfnUU6lzYjW0eRaDDJ0g9r2hSkcefjRm74l6mfVV4qz0XWtzC5VFW+fmL
	 La4NwEGzbQ8Z1OvIetOoo/7qb//EZZ5GL3oULSI8An725Xc8D9deOdJTl9HfhbwUdKsd3
	 c77Wph1HioKQ3EiJ3oCRnoj77GXHi5aG9sWNk/dclmeZwrUpCZbYzSQotblDYWthjfwfS
	 RBBgpghHv8Fu4ZsOWd+mDhRtg52YeEFaxsoMyWgp9fjAnqOd1v186u5v8Xd2PGLpHc+t2
	 FfT+j4h1B2/fVwf5ypoZbenHW11gu5fQcmw1IHIzAzoX6pP6Xwzo7ygmcewP67XmBzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=ocecZAyp;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED70E606A31D;
	Wed, 16 Dec 2026 16:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED70E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=ocecZAyp
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jqKHZ3J2tzlfh91;
	Wed, 16 Dec 2026 16:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797438839; x=1800030840; bh=oKyuMdZteLz5V5+uq29xyjjD
	DT6b3OnISwWigGVEsKs=; b=ocecZAypfI1K4xE6xmtWAxl/BbQAMOPGlmo8cK3f
	rBqGZNA9yYg/1gqnWmXqLYEqbjQaKighuP24Nn0eCjMQvByNQ6ZLV32DYTtaNxjf
	Af5yvFPPs4ncj9Jn9nnh3YjcLlGZq+xFLai3mz2zT3NuO9czkqD9q5g7OGxVHBlk
	9Qeau0I0UM+CCcgZO6FamrhweqMKQhwo76nU2bbvlID3sElhaa3rliYtD6g2h+H8
	Z8mw5yMJt2h3Np9aBMk3ZfDzelPFpifWV2Nnsn5I7I52Pjhtg9ynj4RdnUq8e5/r
	hTLF5lPLJoioqpnaLdG01P79BtvdNhpW+U5wRMeVECvh0g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id s3dZmNWfLhqr; Wed, 16 Dec 2026 16:33:59 +0000 (UTC)
Received: from [100.71.29.13] (unknown [104.133.198.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jqKHV6h8lzlgy4t;
	Wed, 16 Dec 2026 16:33:58 +0000 (UTC)
Message-ID: <58f87014-321d-4f3c-b611-20f8e4355165@acm.org>
Date: Wed, 16 Dec 2026 08:33:58 -0800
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
Subject: Re: [PATCH v2] scsi: scsi_debug: Reject FORMAT MEDIUM on non-tape
 devices
To: Zhao Gongyi <zhaogongyi@bytedance.com>, mkp@kernel.org
Cc: James.Bottomley@HansenPartnership.com, Kai.Makisara@kolumbus.fi,
 linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261216035824.85032-1-zhaogongyi@bytedance.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261216035824.85032-1-zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 11:58 AM, Zhao Gongyi wrote:
 > diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
 > index c5c4312e23aac..fa2dbbd48dfbe 100644
 > --- a/drivers/scsi/scsi_debug.c
 > +++ b/drivers/scsi/scsi_debug.c
 > @@ -3719,6 +3719,10 @@ static int resp_format_medium(struct scsi_cmnd 
*scp,
 >  	int res = 0;
 >  	unsigned char *cmd = scp->cmnd;
 >
 > +	if (scp->device->type != TYPE_TAPE) {
 > +		mk_sense_invalid_opcode(scp);
 > +		return check_condition_result;
 > +	}
 >  	if (cmd[2] > 2) {
 >  		mk_sense_invalid_fld(scp, SDEB_IN_DATA, 2, -1);
 >  		return check_condition_result;

Limiting this check to resp_format_medium() leaves the root cause in
scsi_debug_queuecommand() unfixed: when oip->num_attached == 0,
scsi_debug_queuecommand() still skips checking (devsel & oip->devsel).

As a result, the other DS_SSC leaf entries in opcode_info_arr[] are
still dispatched on non-tape devices (where devip->tape_blocks[0] is
NULL and devip->tape_eop[0] is 0), and three of them still hit NULL
pointer dereferences:

- WRITE FILEMARKS(6) (0x10) in resp_write_filemarks(): tape_eop[0] - 1
   underflows to UINT_MAX, so (devip->tape_blocks[partition] + pos)->fl_size
   dereferences NULL (both when count > 0 and when count == 0).
- SPACE(6) (0x11) in resp_space(): blp = devip->tape_blocks[partition] + pos
   is NULL and blp->fl_size is dereferenced for code 0 (count > 0),
   code 1 (count > 0), and code 3 (EOD).
- ERASE(6) (0x19) in resp_erase(): blp = devip->tape_blocks[partition] + pos
   is NULL and blp->fl_size = TAPE_BLOCK_EOD_FLAG dereferences NULL.

In addition, READ BLOCK LIMITS(6) (0x05), LOCATE(10) (0x2b), and
REWIND (0x01) are still accepted on non-tape devices, and DS_NO_SSC leaf
commands (e.g. READ CAPACITY(10), UNMAP, COMPARE AND WRITE, ATOMIC
WRITE(16), and WRITE SCATTERED(16)) are still accepted on tapes, even
though resp_rsup_opcodes() already filters leaf entries via oip->devsel.

Your v1 patch hit a LOG SENSE failure on tape drives only because
SDEB_I_LOG_SENSE (0x4d) in opcode_info_arr[] was given DS_NO_SSC by
commit eaa326f5a8e8 ("scsi: scsi_debug: Enable different command
definitions for different device types"), even though LOG SENSE is also
valid for tape devices (which currently causes REPORT SUPPORTED
OPERATION CODES to omit 0x4d on tapes as well).

For v3, could you please:
1. Restore the (devsel & oip->devsel) == 0 check for leaf entries in
    scsi_debug_queuecommand().
2. Change SDEB_I_LOG_SENSE in opcode_info_arr[] from DS_NO_SSC to DS_ALL
    (and check whether SDEB_I_WRITE_BUFFER should also be DS_ALL).
3. Point the Fixes tag to commit eaa326f5a8e8 ("scsi: scsi_debug:
    Enable different command definitions for different device types").

Thanks,

Bart.
