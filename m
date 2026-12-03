Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283299;
	b=1LI6OxmWT6C59Kf8zgPlfLYot+PH/L6lM4/oQSdgrj5CkpbhRyE94e9rbVdqP0ShuCal
	 dQDmO2tCt7VcgZmiK9bM6PggtpHTwLfq38/zyJ0c76KbLS82AbZGTHIDdY5YiHnOxQtU5
	 KTFNwyWjRd2jlYXJQWv7Fk1azg8u/PLGwX+0duoueJslthP5Rt6ufC1DmlLi1pTNmW0W7
	 ehAI/wgT1ZAZnbZ5xq3XFQllsfutgbcjOoxJspcqJBRagtEdiQd7BWwV6vfqlEbKtzbPQ
	 1elGIgV20yogN9BzDtPv2NToQ0st2QZhA3jEABwl2U8k8728jMTuCqsQKedYLFK1HWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283299;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=vTdc7T+HcrLhWT0lhJvkAry1E80aqghOS6wCJQEFUQ0=;
	b=NFwCr/MoypxCbRrL6Iov7jamjnB4sHGQgP0pyvEZpgEJN4ApGVhjM16NisjJdog7cVwm
	 obdfDk8rF1JkAFVZtcAetjAV7c0qStH4K2dAGl25hnV7i+PLnnawB2cbcomw4cN4HxB6L
	 d0yGUKRa9Ub0nUjote/MRoZne6aHNO22TKpk4BEV6Ty3X9/qsskv988YfFf9jNJq/uhy2
	 PWVxybOsIL8wpjAv70WUTPYa1xMJ5SsQK0uTV1zNgjddKRgmPM8bQGjRZuB0N5foHbspo
	 pCn4pGNEY+d73LvOeu8Eu2owzz/QFbgW3ISVsbqrTsM8zjEDtfP2vGcmS18oxuQCyNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YsV67y2y;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=q2mGdFdG;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YsV67y2y;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=q2mGdFdG;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F228606A32C;
	Thu,  3 Dec 2026 07:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F228606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YsV67y2y;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=q2mGdFdG;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YsV67y2y;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=q2mGdFdG
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 9671A34C1A;
	Thu,  3 Dec 2026 07:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796283296; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vTdc7T+HcrLhWT0lhJvkAry1E80aqghOS6wCJQEFUQ0=;
	b=YsV67y2y4gkIAYEi0DGGCpWUFSxBOKOlUdf+cP3tVCFs5kiSguPsiPqjhVzK9ki+PqYMXe
	WcOXX1m6OYipJ7+9vwNz3POE09Ub2v2oyYShJvuDuLfbW2wmeIPFqxw/Wmd231oEc45Nzz
	Rw+FGfgU+c7Lar4NgPIj3zvMHyTVkkY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796283296;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vTdc7T+HcrLhWT0lhJvkAry1E80aqghOS6wCJQEFUQ0=;
	b=q2mGdFdG3f4hEnlmoUvOk3nlxGIMmNEprp6HiVZMtMGlqULUiWzlrn0NJrMuMaPmEI0dA2
	SG8rQtHyZwDEfuDA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=YsV67y2y;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=q2mGdFdG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796283296; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vTdc7T+HcrLhWT0lhJvkAry1E80aqghOS6wCJQEFUQ0=;
	b=YsV67y2y4gkIAYEi0DGGCpWUFSxBOKOlUdf+cP3tVCFs5kiSguPsiPqjhVzK9ki+PqYMXe
	WcOXX1m6OYipJ7+9vwNz3POE09Ub2v2oyYShJvuDuLfbW2wmeIPFqxw/Wmd231oEc45Nzz
	Rw+FGfgU+c7Lar4NgPIj3zvMHyTVkkY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796283296;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vTdc7T+HcrLhWT0lhJvkAry1E80aqghOS6wCJQEFUQ0=;
	b=q2mGdFdG3f4hEnlmoUvOk3nlxGIMmNEprp6HiVZMtMGlqULUiWzlrn0NJrMuMaPmEI0dA2
	SG8rQtHyZwDEfuDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2B3B91348F;
	Thu,  3 Dec 2026 07:34:55 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id xD0cAZ8bEWuzaQAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 03 Dec 2026 07:34:55 +0000
Message-ID: <b8729f7f-a273-4f53-bd46-c69aa8e5d72e@suse.de>
Date: Thu, 3 Dec 2026 08:34:54 +0100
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
Subject: Re: [PATCH v17 04/10] sched/isolation: Prevent out-of-bounds read in
 isolcpus= boot parameter parser
To: Aaron Tomlin <atomlin@atomlin.com>, axboe@kernel.dk, tglx@kernel.org,
 aacraid@microsemi.com, James.Bottomley@HansenPartnership.com,
 mkp@kernel.org, frederic@kernel.org, bigeasy@linutronix.de,
 gmaglione@redhat.com, vgoyal@redhat.com, stefanha@redhat.com,
 miklos@szeredi.hu
Cc: dwagner@suse.de, eperezma@redhat.com, tom.leiming@gmail.com,
 ionut.nechita@windriver.com, corbet@lwn.net, vincent.guittot@linaro.org,
 mingo@redhat.com, peterz@infradead.org, radu@rendec.net,
 akpm@linux-foundation.org, steve@abita.co, sean@ashe.io, chjohnst@gmail.com,
 neelx@suse.com, mproche@gmail.com, nick.lange@gmail.com,
 marco.crivellari@suse.com, rishil1999@outlook.com,
 linux-doc@vger.kernel.org, linux-block@vger.kernel.org,
 linux-scsi@vger.kernel.org, virtualization@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, fuse-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261129045436.255364-1-atomlin@atomlin.com>
 <20261129045436.255364-5-atomlin@atomlin.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261129045436.255364-5-atomlin@atomlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 9671A34C1A
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.00 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com,outlook.com];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[37];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_CC(0.00)[suse.de,redhat.com,gmail.com,windriver.com,lwn.net,linaro.org,infradead.org,rendec.net,linux-foundation.org,abita.co,ashe.io,suse.com,outlook.com,vger.kernel.org,lists.linux.dev];
	DKIM_TRACE(0.00)[suse.de:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	R_RATELIMIT(0.00)[to_ip_from(RLa69n94r1o5e7q6w56nwf4kxm)];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.00

On 11/29/26 5:54 AM, Aaron Tomlin wrote:
> The "isolcpus=" boot parameter parser in housekeeping_isolcpus_setup()
> contains an out-of-bounds memory read bug when handling unterminated
> flags.
> 
> When parsing the boot parameter string, the logic expects flags to be
> comma-separated. If a user passes an unrecognised or legitimate flag
> at the very end of the string without a trailing comma (e.g.,
> "isolcpus=unknown"), the strict strncmp() checks will fail.
> 
> The execution then falls through to a fallback for loop designed to
> skip the unknown sub-parameter. This inner loop consumes characters until
> it encounters either a comma or the NULL terminator ('\0'). When the loop
> terminates due to hitting the end of the string, the str pointer rests
> exactly on the NULL terminator.
> 
> However, immediately following this inner loop, the code unconditionally
> executes str++. This advances the pointer past the end of the string
> and into uninitialised memory. The outer while (isalpha(*str)) loop
> subsequently evaluates this out-of-bounds memory. If the adjacent byte
> happens to be alphabetical, the parser will continue reading garbage
> data, potentially leading to undefined behavior or boot anomalies.
> 
> Fix this by adding a bounds check immediately before the pointer
> increment. This ensures the parsing loop cleanly terminates when
> reaching the end of the boot parameter string.
> 
> Fixes: 3662daf023500 ("sched/isolation: Allow "isolcpus=" to skip unknown sub-parameters")
> Cc: stable@vger.kernel.org
> Reviewed-by: Valentin Schneider <vschneid@redhat.com>
> Signed-off-by: Aaron Tomlin <atomlin@atomlin.com>
> ---
>   kernel/sched/isolation.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/kernel/sched/isolation.c b/kernel/sched/isolation.c
> index c0c8b8862cbd..9198f6dbdadb 100644
> --- a/kernel/sched/isolation.c
> +++ b/kernel/sched/isolation.c
> @@ -380,6 +380,8 @@ static int __init housekeeping_isolcpus_setup(char *str)
>   		}
>   
>   		pr_info("isolcpus: Skipped unknown flag %.*s\n", len, par);
> +		if (!*str)
> +			break;
>   		str++;
>   	}
>   

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
