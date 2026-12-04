Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402386;
	b=tpxviiPSp1x/G9GYkG1jxySgjQ8QBP5LVIGPPffNQ48HamDDSM/ob144io2hPiWrFfp7
	 d4Ce6kUNIZzH1qVL0k2fuJ4nr67luvos9Zi6unM5vHRffEwzSdx9ri2huoTgZ0z1VFBNj
	 2KSghC25hbDV0vU3Naa2Enew1yKiW0JT+kBLzBLLwhwHgw7UbePIUAk4dA94r5znxO0H4
	 PiLRdaQPcWYFXFA5odTrwOGvf7TFWS9Np0g9vpjneQf/DUdMOHwRfDhG9gr7XdO0pfhKd
	 Wvz7ZQr6DUIn8qqsELFfQh8ifwudiSnLL5aaf0HvXelOwp3QjImz+zHpam3Lucs2YMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=E/u2X6Ll0adIrHy1sINBhHDzhpOf17SVmXYO6Ki5LCI=;
	b=411wT2d4uxYBIalRxMRLFBor9ufFkLbw9V5B2mqf3gBsQouB9M1autWyLBduaazNFSPN
	 v/cfGI6WdpDVI9nQxTC/5hclQnV/kS40dmbNP7MV2DOSkPgYdKt3a9GHVEnGfqdVL/9Oc
	 gClMdCr5kofjXsEj+SKe/Muq1kSMmmKBuza9mwcqTXoAlTPiFodnejE7bmX1SIz+duUr3
	 fMgzo/dwXn/yXzmxs9ds4uqJEYkM/UWsN9Phu6eNYXuD0+pILw6ByIilJ47wXCg2/8y4B
	 +OyaDwYlGMsPGOO0Fh6bH6ZGiIlY9eoeDZIn0hPDso0Bv7QV5MUxapIXoQZ72y1W+AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=oQ5osK4b;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC2C606A32D
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 16:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC2C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=oQ5osK4b
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jgxzj3LThz1XMFwj;
	Fri,  4 Dec 2026 16:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796402380; x=1798994381; bh=E/u2X6Ll0adIrHy1sINBhHDz
	hpOf17SVmXYO6Ki5LCI=; b=oQ5osK4b+nzzF0MN144DT683aG5cvZNrmF5k3WLD
	knACDsLWieRnjlxyOGB3neueDsPJ9lEGZUZLehySVX76zDC5kfLY7fKjCkG2tXve
	wu3GtizhgJNaQxJXBGGkpgC1p/crUZsra+S1eT7iKifLKVz326iZCDfs5PyTsPmV
	rwBOHGLV+/N1+SVZnJPcHHwXwCHT9jzCOGWcfUVJEsWi1ioAlOB35+kDYDvRN8Dx
	U41WI9TIMxBp6th7vLculkewd6nHJXRigtkUd9sNVb6UxfP6WeEGBJolj8J+qVqg
	FpytP0YHsOonC0yod/IH4DyX8YRYj+c5eRB0XgPhRrn60w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id RvSCBCpys4XM; Fri,  4 Dec 2026 16:39:40 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jgxzc1s1hz1XM30n;
	Fri,  4 Dec 2026 16:39:40 +0000 (UTC)
Message-ID: <ef622e3f-a6ae-48e1-a62e-e13dc0b34498@acm.org>
Date: Fri, 4 Dec 2026 08:39:31 -0800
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
Subject: Re: [PATCH] scsi: sd: Validate MODE SENSE lengths in
 cache_type_store() and sd_read_app_tag_own()
To: tikipiya0531 <tikipiya0531@proton.me>,
 "linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>
Cc: "James.Bottomley@HansenPartnership.com"
 <James.Bottomley@HansenPartnership.com>,
 "martin.petersen@oracle.com" <martin.petersen@oracle.com>
References: <nTA0JpUV-3_YjaXfC6yAVNnW9-NLW5-dG1WoC8pRITGGORce9irOzQ3bkzRd6VzG5pIsNZ08_ejumoA9o_4rZezvOctyR_WGgk45eZ0kg0A=@proton.me>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <nTA0JpUV-3_YjaXfC6yAVNnW9-NLW5-dG1WoC8pRITGGORce9irOzQ3bkzRd6VzG5pIsNZ08_ejumoA9o_4rZezvOctyR_WGgk45eZ0kg0A=@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 8:17 AM, tikipiya0531 wrote:
 > The fix for CVE-2026-98232 (commit 3d676e458fe0) added validation of
 > the device-supplied MODE SENSE length fields in scsi_cdl_enable(), but
 > two other consumers of the same fields in the sd driver were left
 > unvalidated.

Please follow the kernel commit citation format (as flagged by
scripts/checkpatch.pl):
commit 3d676e458fe0 ("scsi: core: Validate MODE SENSE lengths in 
scsi_cdl_enable()").

Also, there are not just two unvalidated consumers in drivers/scsi/sd.c:
sd_read_io_hints() (called unconditionally from sd_revalidate_disk())
also consumes MODE SENSE(10) lengths without clamping data.length to
SD_BUF_SIZE, double-counts data.header_length (data.length already
includes the header length), ignores data.block_descriptor_length, and
applies ALIGN_DOWN() relative to buffer rather than start.

 > cache_type_store() computes the MODE SELECT length and the page
 > pointer from data.length, data.header_length and
 > data.block_descriptor_length without any check. A device reporting a
 > total length shorter than its header plus block descriptors makes the
 > unsigned subtraction wrap, so the read-modify-write of the Caching
 > page and the subsequent scsi_mode_select() operate past the end of
 > the 64-byte stack buffer.

Note that out-of-bounds accesses in cache_type_store() do not require
unsigned underflow: header_length + block_descriptor_length >= 
sizeof(buffer)
can happen when data.length is large, and even with
block_descriptor_length == 0, data.length > sizeof(buffer) clamps len to
64 while buffer_data = buffer + header_length, causing scsi_mode_select()
to read header_length bytes past the end of buffer.

 > Validate the header fields in both functions the same way
 > scsi_cdl_enable() does: walk header_length and
 > block_descriptor_length against the amount of data actually returned
 > and bail out if the mode page does not lie entirely within it.

This description (and both inline comments below) is inaccurate: the
code does not verify that the entire mode page lies within the returned
data (it caps avail with min_t(..., buf_size) and does not check the
mode page's own page-length field). It only ensures that the mode
header, block descriptors, and the accessed prefix bytes (3 bytes in
cache_type_store(), 6 bytes in sd_read_app_tag_own()) fit within
min(data.length, buf_size).

 > Fixes: 3d676e458fe0 ("scsi: core: Validate MODE SENSE lengths in 
scsi_cdl_enable()")

This Fixes: tag is incorrect. Commit 3d676e458fe0 fixed scsi_cdl_enable()
and did not introduce the bugs in drivers/scsi/sd.c. The introducing
commits are:

- 6bdaa1f17dd3 ("[SCSI] allow displaying and setting of cache type via 
sysfs")
- e0597d70012c ("[SCSI] sd: Identify DIF protection type and application 
tag ownership")

Since these are separate bugs introduced by different commits, please
consider splitting them into separate patches with accurate Fixes: tags
(and Cc: stable@vger.kernel.org if intended for stable).

 > Signed-off-by: tikipiya <tikipiya0531@proton.me>

Per Documentation/process/submitting-patches.rst ("Sign your work - the
Developer's Certificate of Origin"), Signed-off-by: must use a known
identity rather than a pseudonym/handle. In addition, the name in From:
("tikipiya0531") does not match Signed-off-by: ("tikipiya").

 > ---
 > --- a/drivers/scsi/sd.c
 > +++ b/drivers/scsi/sd.c
 > @@ -148,6 +148,7 @@

This patch appears to be generated against an older kernel tree and does
not apply to mainline (the hunk below also has a missing leading tab on
the sdkp->max_retries context line). Please rebase on the current scsi
tree, generate patches with `git format-patch`, and check them with
`scripts/checkpatch.pl`.

 > @@ -187,8 +188,25 @@
 >  	if (scsi_mode_sense(sdp, 0x08, 8, 0, buffer, sizeof(buffer), 
SD_TIMEOUT,
 >  		    sdkp->max_retries, &data, NULL))
 >  		return -EINVAL;
 > -	len = min_t(size_t, sizeof(buffer), data.length - data.header_length -
 > -		  data.block_descriptor_length);
 > +
 > +	/*
 > +	 * The length fields in the mode parameter header are supplied by
 > +	 * the device and cannot be trusted. Validate them before use,
 > +	 * mirroring scsi_cdl_enable(): the mode page must lie entirely
 > +	 * within the data actually returned, and at least the three page
 > +	 * bytes accessed below must be present.
 > +	 */
 > +	avail = min_t(size_t, data.length, sizeof(buffer));
 > +	if (data.header_length > avail)
 > +		return -EINVAL;
 > +	avail -= data.header_length;
 > +	if (data.block_descriptor_length > avail)
 > +		return -EINVAL;
 > +	avail -= data.block_descriptor_length;
 > +	if (avail < 3)
 > +		return -EINVAL;
 > +
 > +	len = avail;
 >  	buffer_data = buffer + data.header_length +
 >  		data.block_descriptor_length;
 >  	buffer_data[2] &= ~0x05;

Rather than duplicating this validation sequence across scsi_cdl_enable(),
cache_type_store(), sd_read_app_tag_own(), and sd_read_io_hints(), how
about introducing a small helper (e.g. in include/scsi/scsi_device.h)
that validates struct scsi_mode_data against the buffer length and
required page length and returns the page offset / remaining length?
Note also that data.header_length is __u8 and
data.block_descriptor_length is __u16, so
`offset = data.header_length + data.block_descriptor_length` cannot
overflow size_t or unsigned int.

Also, in cache_type_store(), because buffer_data skips over any block
descriptors returned by the device, data.block_descriptor_length and
data.longlba should be cleared to 0 alongside data.device_specific = 0
before calling scsi_mode_select(). Otherwise, if a device ignores DBD
and returns a non-zero block_descriptor_length, scsi_mode_select() will
emit a header claiming block descriptors are present even though only
the Caching mode page follows.

 > @@ -3262,6 +3280,7 @@
 >  static void sd_read_app_tag_own(struct scsi_disk *sdkp, unsigned 
char *buffer)
 >  {
 >  	int res, offset;
 > +	unsigned int avail;

Please use consistent types across both functions (size_t vs unsigned int).

 >  	struct scsi_device *sdp = sdkp->device;
 >  	struct scsi_mode_data data;
 >  	struct scsi_sense_hdr sshdr;
 > @@ -3286,6 +3305,24 @@
 >  		return;
 >  	}
 >
 > +	/*
 > +	 * The length fields in the mode parameter header are supplied by
 > +	 * the device and cannot be trusted. Validate them before using
 > +	 * them to index buffer[], mirroring scsi_cdl_enable(): the
 > +	 * Control mode page must lie entirely within the data actually
 > +	 * returned (at most the 36 bytes requested above), including the
 > +	 * page byte read at offset + 5 below.
 > +	 */
 > +	avail = min_t(unsigned int, data.length, 36);
 > +	if (data.header_length > avail)
 > +		goto bad_header;
 > +	avail -= data.header_length;
 > +	if (data.block_descriptor_length > avail)
 > +		goto bad_header;
 > +	avail -= data.block_descriptor_length;
 > +	if (avail < 6)
 > +		goto bad_header;

The existing `data.length < 6` check just above is now redundant with
`avail < 6`, and keeping both causes data.length == 5 and
data.length == 6 to print two different warning messages. Handling
`if (res < 0)` separately (with the sshdr dump) and validating
`!data.header_length` together with the length check would be cleaner.

Also please avoid repeating the magic constant 36 between the
scsi_mode_sense() call and the bounds check (e.g. use a local constant).

Thanks,

Bart.
