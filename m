Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284226;
	b=pe9lCM6gSmuLUVjUI1wa35eMk0pAzVfrCOo3hf+xIJHGgXVlJpFemCN//HcFEd2ix84L
	 irppqXPmA5o9HkYME+VzMHy2jMqXTzXsrgPAx637DpcBnNOAKS1DY0V/jCFH1LCUUIgOk
	 WvHsZVf2U9vFfDCwIGWL9teI8t5uVE5rK47eTsFSLBN2P7v05QtT9Sib51BOFB5QI4/la
	 s7cKjedCrlMhJ+LS9RSQURo1QOEtEiOOCKvQevWAQlSVBLllsD1vihMlEJiPx6OclDRig
	 uXqquhgIXQVtHVMwmZgK2lv0Wf3rbw4iXbQcFlWVi8YHSb2XCeW0cVQd5gGQl0gRr9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284226;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Level:X-Spam-Flag;
	bh=u378Sl4DyncXUzE7YVmsoeHlVtu8I2+AGtp3bvDeRHQ=;
	b=wgdSe2gr+fsgWqPvt3j2fNzzCFem4Uc5MlmQ04clA9X6yxZnLLduHGm9ArCkK71hjtdu
	 3AS0i/6sOcvEqYS+7R1enLA0WD1ps5mcFye5kLfXujctUJvfQuiF2M2F+X/0HpwL5M6MH
	 mB2zYYctgjmucG4qRCOb4JZ/vWIHme5ancka3oOGjbl+wSyyg4Z4egROswoNa7XSrfzLv
	 QdDgF5+/p6HPAAuZ9znScBXw02QTciEvPxR8D3QacZNQrL0n7hWu79BXTotu8pa4fwTvE
	 9UksPWy1YiLl6Rw7qPCTfJGWHhsBO6npW0XJ2m8H3zuQfPhsxCXMLFJKsFG/OHjAGiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=m7FztJLY;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZPvBYqPZ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=m7FztJLY;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZPvBYqPZ;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A63B606A680;
	Thu,  3 Dec 2026 07:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A63B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=m7FztJLY;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZPvBYqPZ;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=m7FztJLY;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZPvBYqPZ
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id B32BE5C718;
	Thu,  3 Dec 2026 07:50:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796284223; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u378Sl4DyncXUzE7YVmsoeHlVtu8I2+AGtp3bvDeRHQ=;
	b=m7FztJLYypl93UYq00UwgG7yyfiIWsBUfkSMczoZIbVA6h6TIWZzUFDy+L3o8VPJBIBcCk
	F0BtnLsmogGJZBR7jQBzUfkxEomNMrreRiIGqKe6xixaUjALwayiIj+jBBdgVmLFL5ATPQ
	EmSvSuqnSRa/TmEUnFfu/kcCd/kP7YU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796284223;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u378Sl4DyncXUzE7YVmsoeHlVtu8I2+AGtp3bvDeRHQ=;
	b=ZPvBYqPZeqlAIE1wLforUO7GIFnrKivxU6ofLOAi05ekpFBeIVXp1nFG+cZ517yiqrnRpo
	IZNlNA5X78NVyLCA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796284223; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u378Sl4DyncXUzE7YVmsoeHlVtu8I2+AGtp3bvDeRHQ=;
	b=m7FztJLYypl93UYq00UwgG7yyfiIWsBUfkSMczoZIbVA6h6TIWZzUFDy+L3o8VPJBIBcCk
	F0BtnLsmogGJZBR7jQBzUfkxEomNMrreRiIGqKe6xixaUjALwayiIj+jBBdgVmLFL5ATPQ
	EmSvSuqnSRa/TmEUnFfu/kcCd/kP7YU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796284223;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u378Sl4DyncXUzE7YVmsoeHlVtu8I2+AGtp3bvDeRHQ=;
	b=ZPvBYqPZeqlAIE1wLforUO7GIFnrKivxU6ofLOAi05ekpFBeIVXp1nFG+cZ517yiqrnRpo
	IZNlNA5X78NVyLCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8E64C1352B;
	Thu,  3 Dec 2026 07:50:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id elHbGj4fEWtSeQAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 03 Dec 2026 07:50:22 +0000
Message-ID: <d1cb7972-f3c9-4d0c-891c-ea480c017419@suse.de>
Date: Thu, 3 Dec 2026 08:50:21 +0100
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
Subject: Re: [PATCH v17 10/10] genirq/affinity: Confine pre and post vectors
 to housekeeping CPUs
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
 <20261129072612.257915-5-atomlin@atomlin.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261129072612.257915-5-atomlin@atomlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-11.79 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	TAGGED_RCPT(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[37];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com,outlook.com];
	R_RATELIMIT(0.00)[to_ip_from(RLxytqtu68cujj4wfi14kxder6)];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.de,redhat.com,gmail.com,windriver.com,lwn.net,linaro.org,infradead.org,rendec.net,linux-foundation.org,abita.co,ashe.io,suse.com,outlook.com,vger.kernel.org,lists.linux.dev];
	MID_RHS_MATCH_FROM(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo,atomlin.com:email,windriver.com:email]
X-Spam-Score: -11.79
X-Spam-Level: 
X-Spam-Flag: NO

On 11/29/26 8:26 AM, Aaron Tomlin wrote:
> From: Ionut Nechita <ionut.nechita@windriver.com>
> 
> The managed IRQ affinity spreading for isolcpus=managed_irq restricts the
> affinity of managed interrupt vectors to housekeeping CPUs. However, the
> reserved vectors that do not participate in managed affinity spreading,
> namely affd->pre_vectors (such as the NVMe admin completion queue) and
> trailing affd->post_vectors, are still initialised unconditionally from
> irq_default_affinity, which by default spans all CPUs including isolated
> ones.
> 
> Although these reserved vectors are not marked managed, on a freshly
> probed device an admin queue interrupt can still be delivered to an
> isolated CPU before user space has a chance to re-steer it. On PREEMPT_RT
> this stray threaded interrupt wakeup on an isolated core directly
> perturbs latency-critical workloads.
> 
> When HK_TYPE_MANAGED_IRQ is enabled, confine these reserved pre/post
> vectors to the intersection of irq_default_affinity and the housekeeping
> mask (falling back to the housekeeping mask if that intersection contains
> no online CPUs). This keeps unmanaged device queues off isolated CPUs
> from the moment of allocation while still honouring irqaffinity= when
> configured, and leaves behaviour unchanged when managed_irq isolation is
> disabled. Update the managed_irq documentation to reflect this behaviour.
> 
> Signed-off-by: Ionut Nechita <ionut.nechita@windriver.com>
> Co-developed-by: Aaron Tomlin <atomlin@atomlin.com>
> Signed-off-by: Aaron Tomlin <atomlin@atomlin.com>
> ---
>   .../admin-guide/kernel-parameters.txt         |  3 +-
>   Documentation/core-api/irq/managed_irq.rst    |  9 ++++--
>   kernel/irq/affinity.c                         | 28 +++++++++++++++++--
>   3 files changed, 34 insertions(+), 6 deletions(-)
> 
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
