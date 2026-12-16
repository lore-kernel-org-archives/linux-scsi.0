Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423180;
	b=Yg60wBQJiGXqva5OHS3aram9ukrVVuv20Zz4bylGiIX+N3TXbNtnyAielpgefGRuDp9l
	 aZChDDvCCXU6I2ov+9VkCptnb+MOIGsHMnsXXU73mF0fE+gyapzR2fzipIXqLSnMt1VKa
	 RS+2uk7moUhoNLw9wMQXNZaDn5vriIC3mePxGBFDcDfJs0v3xEt1gFaainpgbooCzy8Yf
	 J/Mw5v7dt/hyCS99szYzZm7hrY+/TaCrMujOUSHO/gZNjVC/X6Cdq9ZWUQHgT1oye4c2t
	 2Ps3GRuJFhZQg394ikPjPTuq/Z/ExlZgkS7lRD1KItWn5OuJBhILu8Sf1UIcNkNlkng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423180;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=gMxD/BCo68ybe9PtHnRi/YzY2b7A1AmlxudUekiAAyA=;
	b=ueqk6YGAEpd2QNkYyoR+fVm42XUPAR25/cOXuQYviFZcA1Q618+qJENtW0GE/jkNaPxp
	 HzruTSpF532IB5dfosUIA1RvAQoLwRY4AGE6uMzcdCTIvDxsw6a5+0UxrMfcIqvUClyOA
	 mnozSyPhvxle6OHL7/TVxj/B9LAHDbITr81G4fdPkThvwXp7XoA6r3CCCOTX9ufMR5SWU
	 bzdO0fZfipxaKImCsyn2R8m3lVczNLOplxDFkJxfBIeFVkBbHyxcex7lvsyYe+vGSV3Dr
	 QYJbVLF0wZ/s1kqhvkNlxlMWXnTbZc/FrVbVlORTY7+g8Gvwi2VuNTHOeVD0CWCLMSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Kpyy6eM4;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=eea5cMRa;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Kpyy6eM4;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=eea5cMRa;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF82606A338;
	Wed, 16 Dec 2026 12:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF82606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Kpyy6eM4;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=eea5cMRa;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Kpyy6eM4;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=eea5cMRa
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 08F17222B4;
	Wed, 16 Dec 2026 12:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797423176; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gMxD/BCo68ybe9PtHnRi/YzY2b7A1AmlxudUekiAAyA=;
	b=Kpyy6eM4dR9VqUDRLS4xDwJX2y/PQITQAoGuUDd88n+O8Ro7DRGcMqcFDq4QAS8bYiLzLb
	wy8ilF5WxkV9oh76+EB5GpibiGrep5pFFR38IM/p6f5zDF7F+fCASizCq4j0NvfRxZYTNH
	bpx74/g1rZvwweDoa16TD9bzuFeoqW8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797423176;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gMxD/BCo68ybe9PtHnRi/YzY2b7A1AmlxudUekiAAyA=;
	b=eea5cMRabU6PiHygUYTSi9/yP9S/eKrJVL2lrZUSoCbKx1CZD5275TvOzYx/mJkAf/a2vu
	sjUMZ/r4yeHE8YCw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=Kpyy6eM4;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=eea5cMRa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797423176; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gMxD/BCo68ybe9PtHnRi/YzY2b7A1AmlxudUekiAAyA=;
	b=Kpyy6eM4dR9VqUDRLS4xDwJX2y/PQITQAoGuUDd88n+O8Ro7DRGcMqcFDq4QAS8bYiLzLb
	wy8ilF5WxkV9oh76+EB5GpibiGrep5pFFR38IM/p6f5zDF7F+fCASizCq4j0NvfRxZYTNH
	bpx74/g1rZvwweDoa16TD9bzuFeoqW8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797423176;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gMxD/BCo68ybe9PtHnRi/YzY2b7A1AmlxudUekiAAyA=;
	b=eea5cMRabU6PiHygUYTSi9/yP9S/eKrJVL2lrZUSoCbKx1CZD5275TvOzYx/mJkAf/a2vu
	sjUMZ/r4yeHE8YCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BBF3C13505;
	Wed, 16 Dec 2026 12:12:55 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id OSxBLEeAImspGQAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 16 Dec 2026 12:12:55 +0000
Message-ID: <46c10160-58f3-4d14-9e4c-2edba4e86f86@suse.de>
Date: Wed, 16 Dec 2026 13:12:55 +0100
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
Subject: Re: [PATCH 1/2] scsi: libfc: Stop subtracting sizeof(struct
 fc_fdmi_attr_entry) from FDMI length
To: Ian Rogers <irogers@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261214181323.531178-1-irogers@google.com>
 <20261214181323.531178-2-irogers@google.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261214181323.531178-2-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-14.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[7];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -14.50
X-Spam-Level: 
X-Rspamd-Queue-Id: 08F17222B4
X-Spam-Flag: NO

On 12/14/26 7:13 PM, Ian Rogers wrote:
> Commit c5b483d5c1a2 ("scsi: libfc: Replace one-element arrays with
> flexible-array members") converted both `struct fc_fdmi_attr_entry::value`
> (`value[1]` -> `value[]`, shrinking `sizeof(struct fc_fdmi_attr_entry)`
> from 5 to 4 bytes) and `struct fs_fdmi_attrs::attr` (`attr[1]` ->
> `attr[]`, removing the pre-commit 5-byte `fc_fdmi_attr_entry` from
> `sizeof(struct fc_fdmi_rhba)` and `sizeof(struct fc_fdmi_rpa)`).
> 
> However, four `len -= sizeof(struct fc_fdmi_attr_entry);` subtractions
> in fc_lport_enter_ms() (fc_lport.c) and fc_ct_ms_fill() (fc_encode.h)
> were left behind, subtracting the post-commit 4-byte entry size from the
> already-exact struct sizes. As a result, every FDMI RHBA and RPA frame
> is under-allocated by 4 bytes, and fc_ct_ms_fill() writes 4 bytes past
> the end of the allocated frame payload.
> 
> Remove the four obsolete subtractions.
> 
> Fixes: c5b483d5c1a2 ("scsi: libfc: Replace one-element arrays with flexible-array members")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
> Found by GCC 15.2 (-Wstringop-overflow) on an x86_64 allyesconfig build;
> Gemini helped audit the warning and draft the patch.
> 
> Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit harness
> driving fc_lport_enter_ms() + fc_ct_ms_fill() across RHBA/RPA in FDMI v1
> and v2 with 0xAA-poisoned skb tailroom: before the patch, all four cases
> overwrote 4 bytes past skb->tail; after this series, zero bytes past
> skb->tail are touched with zero KASAN/UBSAN errors.
> 
>   drivers/scsi/libfc/fc_encode.h | 2 --
>   drivers/scsi/libfc/fc_lport.c  | 2 --
>   2 files changed, 4 deletions(-)
> 
> diff --git a/drivers/scsi/libfc/fc_encode.h b/drivers/scsi/libfc/fc_encode.h
> index e046091a549a..b87e15622b1e 100644
> --- a/drivers/scsi/libfc/fc_encode.h
> +++ b/drivers/scsi/libfc/fc_encode.h
> @@ -200,7 +200,6 @@ static inline int fc_ct_ms_fill(struct fc_lport *lport,
>   	case FC_FDMI_RHBA:
>   		numattrs = 11;
>   		len = sizeof(struct fc_fdmi_rhba);
> -		len -= sizeof(struct fc_fdmi_attr_entry);
>   		len += (numattrs * FC_FDMI_ATTR_ENTRY_HEADER_LEN);
>   		len += FC_FDMI_HBA_ATTR_NODENAME_LEN;
>   		len += FC_FDMI_HBA_ATTR_MANUFACTURER_LEN;
> @@ -457,7 +456,6 @@ static inline int fc_ct_ms_fill(struct fc_lport *lport,
>   	case FC_FDMI_RPA:
>   		numattrs = 6;
>   		len = sizeof(struct fc_fdmi_rpa);
> -		len -= sizeof(struct fc_fdmi_attr_entry);
>   		len += (numattrs * FC_FDMI_ATTR_ENTRY_HEADER_LEN);
>   		len += FC_FDMI_PORT_ATTR_FC4TYPES_LEN;
>   		len += FC_FDMI_PORT_ATTR_SUPPORTEDSPEED_LEN;
> diff --git a/drivers/scsi/libfc/fc_lport.c b/drivers/scsi/libfc/fc_lport.c
> index 32683ea6953c..9213105a050c 100644
> --- a/drivers/scsi/libfc/fc_lport.c
> +++ b/drivers/scsi/libfc/fc_lport.c
> @@ -1463,7 +1463,6 @@ static void fc_lport_enter_ms(struct fc_lport *lport, enum fc_lport_state state)
>   		/* Number of HBA Attributes */
>   		numattrs = 11;
>   		len = sizeof(struct fc_fdmi_rhba);
> -		len -= sizeof(struct fc_fdmi_attr_entry);
>   
>   		len += FC_FDMI_HBA_ATTR_NODENAME_LEN;
>   		len += FC_FDMI_HBA_ATTR_MANUFACTURER_LEN;
> @@ -1498,7 +1497,6 @@ static void fc_lport_enter_ms(struct fc_lport *lport, enum fc_lport_state state)
>   		/* Number of Port Attributes */
>   		numattrs = 6;
>   		len = sizeof(struct fc_fdmi_rpa);
> -		len -= sizeof(struct fc_fdmi_attr_entry);
>   		len += FC_FDMI_PORT_ATTR_FC4TYPES_LEN;
>   		len += FC_FDMI_PORT_ATTR_SUPPORTEDSPEED_LEN;
>   		len += FC_FDMI_PORT_ATTR_CURRENTPORTSPEED_LEN;

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
