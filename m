Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283823;
	b=toKRbiS5WTZh6TSOvdTZLQ8tPG8PyiaDha/Qu0wDBexhF5WeQxIoIL+H3u07hhnN/Urk
	 zcS9cXyQCCKYRidEGOJ8LQ0+kH+w5pAMLb4AWgAira+VTbeOCOrZf4F3qVtN+TppVOht+
	 USoJZzSvYLyfXlcZXfeafvqpE1PO8pFYfxi5yVGp8lzI4HMuMVK6+YkHG6MOI4V9j2bYQ
	 YqIldfOb5vSO4wkaAG09Ov1gwFIzO6UNZN5euXsmBHSGxJnG5yhtJ6eYmfsk76rY0d2TF
	 Odh9o5MHPhXwGYBGunFp0NKKt9ypBwN4DE2VNvcAQmAHsobCIKDgIplefSGDVRRHH5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283823;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=bTTtDjMldKsGGf3XibD1RzDS97d+cx9QcskUasuwcMA=;
	b=y4qBJN9etYpnBxrFNQSeFlpp6nPAaT4DJwSqNBTyqiPr0Rfd3wUuJPD+l/TdPBKRHvwh
	 grwFOFuCcIltC7vlAtbKsCMdQ0KrDZc+3fEFSWXUitdeIhsEScTZ7EKpGELmlIM/yI+s6
	 hYAHBeTkF804nsVcAvyKOX5+qxg/DgCPfW4jayNEwMJ0+bLVzPMA1PR4VEJFHRnQh6xE4
	 aylVgAhJ+nJ7W82s/TJc82lw4tvEuq/K2llCCqz4FR7OxCb+IsWWlTrsVIt2Xq7sv0rWe
	 UqXylIF/9T40m7vYVvOtYqgZ2g82hzLBx3jsMB9dQrIIQiQCsq9Vu8Ahkd2T2V8Ptuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kyjcKW5k;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aIgvF71f;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kyjcKW5k;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aIgvF71f;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C96606A322;
	Thu,  3 Dec 2026 07:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4C96606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kyjcKW5k;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aIgvF71f;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kyjcKW5k;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aIgvF71f
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 0C6B934C69;
	Thu,  3 Dec 2026 07:43:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796283821; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bTTtDjMldKsGGf3XibD1RzDS97d+cx9QcskUasuwcMA=;
	b=kyjcKW5kXqugVBPWPau8lP/CFoAHdmsPLVZUVKFKo5F8sSQY0BJwCnKupeef3j5zhrpsN+
	L0Vvd2/rIpVpplAr2D1Vwd/teXHQ8zu4qPXw0AKtPhUUwA8ToQrcjB3eSRD7pY0nhs1jmm
	G54nlCh8rs+DmTxTnu4iFH5X6kHkIO0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796283821;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bTTtDjMldKsGGf3XibD1RzDS97d+cx9QcskUasuwcMA=;
	b=aIgvF71f5OgGlWu5Ua4LQVokc23aavyS+kJ4HP7aNfuP47UUO4n9j1So5MlxDa2euqttY9
	esct8np1FXvKXuDQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=kyjcKW5k;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=aIgvF71f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796283821; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bTTtDjMldKsGGf3XibD1RzDS97d+cx9QcskUasuwcMA=;
	b=kyjcKW5kXqugVBPWPau8lP/CFoAHdmsPLVZUVKFKo5F8sSQY0BJwCnKupeef3j5zhrpsN+
	L0Vvd2/rIpVpplAr2D1Vwd/teXHQ8zu4qPXw0AKtPhUUwA8ToQrcjB3eSRD7pY0nhs1jmm
	G54nlCh8rs+DmTxTnu4iFH5X6kHkIO0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796283821;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bTTtDjMldKsGGf3XibD1RzDS97d+cx9QcskUasuwcMA=;
	b=aIgvF71f5OgGlWu5Ua4LQVokc23aavyS+kJ4HP7aNfuP47UUO4n9j1So5MlxDa2euqttY9
	esct8np1FXvKXuDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D47B81352B;
	Thu,  3 Dec 2026 07:43:39 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 5zbdKKsdEWtgcgAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 03 Dec 2026 07:43:39 +0000
Message-ID: <80b463ff-7e31-4b07-aea8-1eac69c58f7f@suse.de>
Date: Thu, 3 Dec 2026 08:43:39 +0100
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
Subject: Re: [PATCH v17 07/10] virtio-fs: honour isolcpus=managed_irq in queue
 mapping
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
 <20261129072612.257915-2-atomlin@atomlin.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261129072612.257915-2-atomlin@atomlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,atomlin.com:email]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.00
X-Spam-Level: 
X-Rspamd-Queue-Id: 0C6B934C69

On 11/29/26 8:26 AM, Aaron Tomlin wrote:
> Since commit df28040c7f24 ("virtio_fs: store actual queue index in
> mq_map"), fs->mq_map is zero-initialised to 0 (VQ_HIPRIO, the
> forget-only virtqueue) while virtio_fs_map_queues() populates entries
> only for CPUs in get_vq_affinity(). When isolcpus=managed_irq restricts
> managed interrupt affinity to housekeeping CPUs, isolated CPUs remain at
> VQ_HIPRIO; requests submitted from them are treated as forget objects by
> virtio_fs_hiprio_done_work() and freed via kfree() without calling
> fuse_request_end(), corrupting slab state and hanging the caller.
> 
> Cap fs->num_request_queues to the HK_TYPE_MANAGED_IRQ housekeeping CPU
> count when enabled (or num_possible_cpus() otherwise), use
> group_mask_cpus_evenly() in the software fallback path, and spread any
> unmapped possible CPUs across active request queues so every possible
> CPU maps to a valid VQ_REQUEST queue.
> 
> Signed-off-by: Aaron Tomlin <atomlin@atomlin.com>
> ---
>   fs/fuse/virtio_fs.c | 98 ++++++++++++++++++++++++++++++++++-----------
>   1 file changed, 75 insertions(+), 23 deletions(-)
> 
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
