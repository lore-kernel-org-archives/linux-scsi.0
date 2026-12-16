Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438980;
	b=ZL6591+bfjEBmcwbdJtHtOtu2QQIUOjgB8j5Noz5hAQSlVv6iJR/6gXzN2wzhzuj6tl1
	 aimqEM80SCh/5ZcaQ7b+5yrUiavr0vUIFJ2GCN1pe9WfPoP/r1DWLv6+GSrvzx2qvViVg
	 cKS/xjMfdt8ITLsmpyiozisxCRkeERnazU4svjCaGy4ebuQvulDf8mJv6VMd+MAVFoO/n
	 FjnZkVKgQucJ2DSpTkZnmdNaOY7XwxLpY1LN+PyXRntGAn9Z3AVV2qplewWGrbtsKqC64
	 mEA8JfbimPNWowBOGhkShyy06KO9fvfTszDDsmWHkH8bGTUW2tWhFhyeb2nMIiUQeRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BGyjDDFpXYFp4h9GA5VDZYzdsHbObCETXafle4/8puU=;
	b=uhHdtogt6mdcMa8psz7PHCpTV+zccWLqpDKONnpwvqjU4bVv6/TuJHmQUu8H08ohs0L/
	 15hem42iBqlnv1eP0gg/ase29aqiXE/dlwXftGTjYFnL43fM0P+ZOsIdXnTYue8zWPfhd
	 ObUYzqXcm7WYxibmjWc46e/JCCWrPwnSsgSB7hhAX1x/pgwYBQtrm0Oz82t3UFmaYh5It
	 gOL4IfQKuB1uSrX5mbg8BIVVmYiY5R+dloeZT4daBbXh8jZIDhmxDrHYT8T23qfJvJqU1
	 +FxftKAuJg4I/WrxwkI5nLTxLGYSEEf8iDpCSeHUncDqNZD3qaPWbShsnMpMGQy8acQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=T4a1C3Bz;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E396606A31D;
	Wed, 16 Dec 2026 16:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E396606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=T4a1C3Bz
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jqKLC73hTzlfhPm;
	Wed, 16 Dec 2026 16:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797438977; x=1800030978; bh=BGyjDDFpXYFp4h9GA5VDZYzd
	sHbObCETXafle4/8puU=; b=T4a1C3BzNdEKBIxYzmHTMCrZdr898SLh13AIWvMe
	s6/tCMatkCBQL2LuykkKdQvE3AXJbx7VjpHV92hPfH1Z7idXsJHslLD/yapDB/yN
	cVW/nwnjVfdqRCAjabAAwsEQgs0w0U1w1D8EvjhsYqhPft56iYV9FFXuuNmntzbr
	Iq7+d2YzsA2ONCIOelHNqHUPL88TZ/jmLlDMea4cwzLrga0Xm/m/V9ULUvIMhKA2
	7mYipab2V22vjpYkCkFEZQzAEt/mwTJJ9Qb0p5Xk0yCVyDl2sAjjZvHtp2UcW4Ec
	MhHgXcPXddFC0PE/7/dDnLUt5EzFeu4CHTDrdLmknIEFtw==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id PCl9AIBqIl9A; Wed, 16 Dec 2026 16:36:17 +0000 (UTC)
Received: from [100.71.29.13] (unknown [104.133.198.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jqKL93Gdpzlfvq0;
	Wed, 16 Dec 2026 16:36:17 +0000 (UTC)
Message-ID: <70fb71cb-1822-46eb-92bb-e84375702e87@acm.org>
Date: Wed, 16 Dec 2026 08:36:16 -0800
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
Subject: Re: [PATCH] scsi: scsi_debug: Fix UAF in target fail_reset debugfs
To: luob87709@gmail.com,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Douglas Gilbert <dgilbert@interlog.com>, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261216064515.380-1-luob87709@gmail.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261216064515.380-1-luob87709@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026 at 06:45:15AM +0000, Bin Luo wrote:
 > Pass targetip directly as inode->i_private instead of starget, and use
 > READ_ONCE()/WRITE_ONCE() for targetip->reset_fail.  Because
 > sdebug_tartget_cleanup_async() removes targetip->debugfs_entry via
 > debugfs_remove() before kfree(targetip), debugfs waits for all active
 > fail_reset readers and writers to finish before targetip is freed, and
 > the debugfs handlers no longer dereference starget.

This fix looks good to me: passing targetip directly avoids any
use-after-free on starget after scsi_target_destroy() drops host_lock
and frees starget, debugfs_remove() drains active fail_reset readers
and writers before targetip is freed, and READ_ONCE()/WRITE_ONCE()
closes the concurrent access race on targetip->reset_fail.

 > @@ -1275,17 +1272,16 @@ static int 
sdebug_target_reset_fail_open(struct inode *inode, struct file *file)
[...]
 >  static const struct file_operations sdebug_target_reset_fail_fops = {

sdebug_target_reset_fail_fops does not set .owner = THIS_MODULE, nor do
sdebug_error_fops or sdebug_corrupt_fops. How about converting this
patch into a two-patch series and including a fix for that issue too?

Thanks,

Bart.
