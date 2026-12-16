Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423232;
	b=mcN/+jds5Omj9ErtDigj33+xb/opGPY7SxKqB295IyATySufrDdB5fhyI7V/3jhZgSps
	 AEkyGbhHJUhwPhfXIdieshad1+Yrx00ykT6kX9cunVuaT1/lqm4fJPmR3/XvOzyB8wdkX
	 g4kjIS4an6pllY+XdlDMCK25cuI9lIg3isgN85gheMpmTHakXPWNnGKDKwJYn89xtKJvx
	 tsoIRt4/UNKsFS7OgHxEUxddcTixbncGnrHK1ktk24DzRJAe0R528QFPnGcIpK3n35oRj
	 4U4WkQdeqNAYo7lniiXNrTd5MwJeTSUBW0rBMFZYEiPaPY7sR0gHjyxB26PFpdjZRQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423232;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=/LBPSnNrNfnDjIEEa0xkZ/ILSGmN5w6uFkGiUzyEwX0=;
	b=4EKZAGdmkHYT4zkAAjtm13lppsfMKgUwY2BvnooxluMGutGBNDjdsa8PLVRHiYGYx0f7
	 XDEX2xd0tCNpE/r1ZIhkH0bDLgsURa9mwreM/t/fs8I8GxiySRg5J4WPjaP0iDnh4eQTL
	 Hk+9spOu2QEsz2J+lXz5fJ+aBWkAccEbehAqR77lqDREFCAipZoBzKNxNJKf5cMvB9lWv
	 x1rsDZrslNSwAl1OTs5Qh8fa+OmJZtAWuw3xKipR146CEzBWsVJ2UuCzavyKFKNb90eP6
	 W4q6/748vhGSw9wBuQbdqB1H287sVFBHLYNjNPwEnu9/e9k8qet1F/vMoG4VJVOu2ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Z1FTdcen;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CTBEF5Az;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Z1FTdcen;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CTBEF5Az;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D187606A327;
	Wed, 16 Dec 2026 12:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D187606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Z1FTdcen;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CTBEF5Az;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Z1FTdcen;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CTBEF5Az
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 4F8191F7B1;
	Wed, 16 Dec 2026 12:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797423230; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/LBPSnNrNfnDjIEEa0xkZ/ILSGmN5w6uFkGiUzyEwX0=;
	b=Z1FTdcenabQOe7O8IF1BNHEbjLg6Fjrf7pazOD+/9AxGdYKceed17pd0mz+IuNz1r5iMfP
	CTMSVQn4m++kOTtz4WkXCMN+sQF1QlvoFcGE6rcI6rX0Ikj7kOzIw9ej8daP8cmRqeHGuH
	noymgrEzT+Jt+t+FaY9uCaLo6phqfLs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797423230;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/LBPSnNrNfnDjIEEa0xkZ/ILSGmN5w6uFkGiUzyEwX0=;
	b=CTBEF5AzTI/FgflejKwM36WSc5c1AlAEckQc6Bxo3FTz2OcojUmHaHyIxcZLRXyQsYRyg/
	vxUwkJdaADLS3HCw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=Z1FTdcen;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=CTBEF5Az
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797423230; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/LBPSnNrNfnDjIEEa0xkZ/ILSGmN5w6uFkGiUzyEwX0=;
	b=Z1FTdcenabQOe7O8IF1BNHEbjLg6Fjrf7pazOD+/9AxGdYKceed17pd0mz+IuNz1r5iMfP
	CTMSVQn4m++kOTtz4WkXCMN+sQF1QlvoFcGE6rcI6rX0Ikj7kOzIw9ej8daP8cmRqeHGuH
	noymgrEzT+Jt+t+FaY9uCaLo6phqfLs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797423230;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/LBPSnNrNfnDjIEEa0xkZ/ILSGmN5w6uFkGiUzyEwX0=;
	b=CTBEF5AzTI/FgflejKwM36WSc5c1AlAEckQc6Bxo3FTz2OcojUmHaHyIxcZLRXyQsYRyg/
	vxUwkJdaADLS3HCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2AD2013505;
	Wed, 16 Dec 2026 12:13:50 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Pu+hB36AImvyGQAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 16 Dec 2026 12:13:50 +0000
Message-ID: <6a0378d2-eb7b-4079-bd32-e69b1589836f@suse.de>
Date: Wed, 16 Dec 2026 13:13:49 +0100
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
Subject: Re: [PATCH 2/2] scsi: libfc: Include FDMI-2 attribute headers in
 fc_ct_ms_fill() length
To: Ian Rogers <irogers@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261214181323.531178-1-irogers@google.com>
 <20261214181323.531178-3-irogers@google.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261214181323.531178-3-irogers@google.com>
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
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_TLS_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MID_RHS_MATCH_FROM(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -14.50
X-Spam-Level: 
X-Rspamd-Queue-Id: 4F8191F7B1
X-Spam-Flag: NO

On 12/14/26 7:13 PM, Ian Rogers wrote:
> In fc_ct_ms_fill(), `len += (numattrs * FC_FDMI_ATTR_ENTRY_HEADER_LEN)`
> is computed before the `if (fc_host->fdmi_version == FDMI_V2)` block
> that adds 7 HBA attributes (RHBA) or 10 port attributes (RPA) to
> `numattrs`. Unlike fc_lport_enter_ms() in fc_lport.c, which adds the
> attribute header bytes after the `FDMI_V2` check, fc_ct_ms_fill() passes
> a length that is 28 bytes (RHBA) or 40 bytes (RPA) too short to
> fc_ct_hdr_fill(), leaving the last 28 (RHBA) or 40 (RPA) bytes of the
> frame payload unzeroed (which for RHBA V2 includes string attributes
> whose trailing bytes are not cleared by fc_ct_ms_fill_attr() when
> empty).
> 
> Move `len += (numattrs * FC_FDMI_ATTR_ENTRY_HEADER_LEN);` after the
> `FDMI_V2` block in both `FC_FDMI_RHBA` and `FC_FDMI_RPA`, matching
> fc_lport_enter_ms().
> 
> Fixes: 82897fefab68 ("scsi: libfc: Add FDMI-2 attributes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
> Found by code inspection while auditing the GCC 15.2 -Wstringop-overflow
> warning in fc_encode.h; Gemini helped audit the issue and draft the
> patch.
> 
> Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit harness
> driving fc_lport_enter_ms() + fc_ct_ms_fill() on an 0xAA-poisoned frame
> buffer: before the patch, RHBA v2 left 12 unzeroed 0xAA bytes inside the
> outgoing payload; after the patch, zero 0xAA bytes remain across all
> four RHBA/RPA v1/v2 cases.
> 
>   drivers/scsi/libfc/fc_encode.h | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
> 
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
