Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267487;
	b=RWI1Wlnhax/V29jrzXUBS36XnMqqEUfPYoJiJ7MLWy3VUGXiB6VK9McNnzP9KDyfYOa3
	 pYiZWN/PoFiHki4b08ThYRuVjKYaZ6hr4Ta4Nu1cFgp5940ruhG4ZrzM4WPv41ENk5aG+
	 fs1ToQPXlB8UDQWQVZBi56nzTfEygl1dcoRTpEgFesWrV11jv+Q+xUz1Rf5P+PbE8mUXD
	 cl49+oAR0KoufxmczqkRnIxf9etlFuiW3QCcW8O9Eyca7GYP/AiHTdMksAAfIRqUsiiiQ
	 g2LHY08UuE197WU8bbAorQHFMun5HR4pzPo9C/yhrSXhWf3E2odBu6YuihgMQuHt48A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GKQd+gX9kOEUXoSRY4m9BYZZdD+gAtyzmnISnxWf7Pg=;
	b=0qqLHTAjZn81tAn+CPwniFhpGZFCJI18SUbooRULXgxh5nGHaTuX6vaUwj8lJSR2uGiF
	 3CbiGh6zJ89kPaLbjYKOryxPCpmJ74HnoN1XsUk5OFQTPHkEgSyMtuRJqnrK8zZtENgFh
	 YnLPyuMDHVnsvcEg3JXkR60qucGWd9+jOWi6/mlqs94EYk51YsJPlQ22uwPG8QMCqrOOG
	 8dLPh6DcBYAUqOX0xmgsaOzQ/9z1DiXkGm4hZBTvvCbuZeBe2MpfllyDaRbKS0yWo68zx
	 jEVqipiqsduBBZXlkISM/bgHPO1BWqZV0o6SaPBpJY7TqbtwQzn3vcKbXS82C/3pDMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=0rJRFkbj;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95194606A327;
	Mon, 14 Dec 2026 16:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95194606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=0rJRFkbj
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jp5wG0sRRz1XM0nl;
	Mon, 14 Dec 2026 16:58:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797267482; x=1799859483; bh=GKQd+gX9kOEUXoSRY4m9BYZZ
	dD+gAtyzmnISnxWf7Pg=; b=0rJRFkbjibU2MuRBxwrllOrOefB7mbKGVQoRCrqP
	0JS/z/TDxY59DdLD4V4yrS+jdpOMknDtdtg7Mj7LJECp2xWwQgNypUhRTj9E/wEB
	hetUaUbRO2HRGM4xu5Bm2HXWU856IrgLGLaUuo6xtyWr9wOnRtbyxGHNqiCO1CQV
	wSyIj6dJ3buIvg+eEe0GVZmv5LnkVBuXIJNDf+1y1hz5dlqdZxXg63B/0EONFXhQ
	c+wVvNpkxxzxB6QgLJj68ACz/RHsplblt5bqArHJM2oHwdWRusvpmueGmZuqeedI
	uEsFdJ2beGs+n5SDPDutp4WGNXZ6lyImRjODsDVAVEps9A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 7l5rxRtHC92r; Mon, 14 Dec 2026 16:58:02 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jp5wB1kVzz1XM6Ht;
	Mon, 14 Dec 2026 16:58:02 +0000 (UTC)
Message-ID: <efe20593-8835-4e7d-84f6-7055355ee394@acm.org>
Date: Mon, 14 Dec 2026 08:58:01 -0800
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
Subject: Re: [PATCH v1] scsi: sd: validate mode data before MODE SELECT
To: Jiacheng Xu <jiacheng.98@bytedance.com>, linux-scsi@vger.kernel.org
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, linux-kernel@vger.kernel.org
References: <20261214080807.1646-1-jiacheng.98@bytedance.com>
 <20261214082207.71688-1-jiacheng.98@bytedance.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261214082207.71688-1-jiacheng.98@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Mon, Dec 14, 2026 at 16:22:07 +0800, Jiacheng Xu wrote:

Since this is a revised version of your previous patch, please label the
next submission [PATCH v2] (or [PATCH v3]), send it as a new thread
rather than in reply to the previous version, and include a brief
changelog below the "---" line. Also please regenerate the patch with
git format-patch, as the diffstat currently shows 15 insertions instead
of 17.

 > cache_type_store() uses a 64-byte stack buffer for MODE SENSE data. It
 > limits the MODE SELECT payload length to the buffer size, but calculates
 > the payload pointer independently from the mode header and block
 > descriptor lengths.
 >
 > A malformed MODE SENSE(6) response with a length of 68 bytes, a
 > four-byte header, and no block descriptor makes the current code pass
 > 64 bytes from buffer + 4 to scsi_mode_select(). This reads four bytes
 > past the end of the stack buffer.

It is worth mentioning the unsigned underflow case here too: if
data.length < data.header_length + data.block_descriptor_length, the
u32 subtraction wraps so len becomes sizeof(buffer) while buffer_data
can point past the 64-byte stack buffer, causing stack out-of-bounds
writes to buffer_data[0] and buffer_data[2] as well as an out-of-bounds
read in scsi_mode_select().

 > Fixes: 6bdaa1f17dd3 ("[SCSI] allow displaying and setting of cache 
type via sysfs")
 > Signed-off-by: Jiacheng Xu <jiacheng.98@bytedance.com>

Please also consider adding Cc: stable@vger.kernel.org.

 > diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
 > index 
dc45df819c426a01615eeaf8ee23a3c6094bbf7c..9291e794f8ad170dfd1774b546b56ae0b763f4d1 
100644
 > --- a/drivers/scsi/sd.c
 > +++ b/drivers/scsi/sd.c
 > @@ -268,10 +269,22 @@ cache_type_store(struct device *dev, struct 
device_attribute *attr,
 >  	if (scsi_mode_sense(sdp, 0x08, 8, 0, buffer, sizeof(buffer), 
SD_TIMEOUT,
 >  			    sdkp->max_retries, &data, NULL))
 >  		return -EINVAL;
 > -	len = min_t(size_t, sizeof(buffer), data.length - data.header_length -
 > -		  data.block_descriptor_length);
 > -	buffer_data = buffer + data.header_length +
 > -		data.block_descriptor_length;
 > +	avail = min_t(size_t, data.length, sizeof(buffer));
 > +	if (data.header_length > avail)
 > +		return -EINVAL;
 > +
 > +	offset = data.header_length;
 > +	avail -= data.header_length;
 > +	if (data.block_descriptor_length > avail)
 > +		return -EINVAL;
 > +
 > +	offset += data.block_descriptor_length;
 > +	avail -= data.block_descriptor_length;
 > +	if (avail < 3)
 > +		return -EINVAL;
 > +
 > +	buffer_data = buffer + offset;
 > +	len = avail;
 >  	buffer_data[2] &= ~0x05;
 >  	buffer_data[2] |= wce << 2 | rcd;
 >  	sp = buffer_data[0] & 0x80 ? 1 : 0;

A few comments on this hunk:

1. If data.length > sizeof(buffer) (including the 68-byte example in the
    commit message), clamping avail to sizeof(buffer) prevents the
    out-of-bounds read, but still sends a truncated mode parameter list
    to scsi_mode_select(). Since cache_type_store() requests only the
    Caching mode page (20 bytes) with DBD set, shouldn't a response with
    data.length > sizeof(buffer) be rejected with -EINVAL instead?

2. Because data.header_length is __u8 and data.block_descriptor_length
    is __u16, their sum cannot overflow size_t (at most 255 + 65535).
    This check can be simplified, for example:

	offset = data.header_length + data.block_descriptor_length;
	if (data.length > sizeof(buffer) || offset > data.length ||
	    data.length - offset < 3)
		return -EINVAL;
	buffer_data = buffer + offset;
	len = data.length - offset;

    (Or using avail = min_t(size_t, data.length, sizeof(buffer)) if
    clamping is intentional.)

    Note also that scsi_cdl_enable() in drivers/scsi/scsi.c has the same
    validation pattern (commit 3d676e458fe0). Factoring this into a
    shared helper (e.g., in include/scsi/scsi_device.h) in a follow-up
    patch would avoid duplicating it while keeping this fix easy to
    backport to older stable trees that lack scsi_cdl_enable().

3. Since buffer_data skips over data.block_descriptor_length bytes and
    len excludes them, buffer_data does not contain any block
    descriptors. However, data.block_descriptor_length (and data.longlba)
    are left unchanged when calling scsi_mode_select(), which copies them
    into the outgoing MODE SELECT parameter header. If a device ignores
    DBD and returns a non-zero block_descriptor_length,
    cache_type_store() will send a malformed MODE SELECT parameter list
    (with the mode page where block descriptors are expected). Clearing
    data.block_descriptor_length and data.longlba alongside
    data.device_specific = 0 (or in a separate patch) would avoid that.

Thanks,

Bart.
