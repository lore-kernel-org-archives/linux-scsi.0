Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587810;
	b=e811HSsoBREKRNI9yIQTtuE4Ek33szrYL9brx46Bnxx5LlaJw1/0cC74GR6AU5q2dyg/
	 jotj5vyuKTxUl1n8uo76fw7BbugwxqRy8y42pSpeLsMWGEnt+AaDEOH3jpOZ6tadaanIe
	 JyRUok69QeiRsblAwBqZr8LRy0yJQWjhg0/oJtG4stXC0A2GVhVd35m9NaOwYML8Zv7j7
	 IrQPsNkfrf32903FcLkklARoAM3pItJ5CI8Xla0LM4EA+4LYUJnB1NnAHnyW0FSZd7dwf
	 GSUaecQYC0tZh/Eak15+asre2QHyQiHdsC1I0/79hg7ZytJpOZapPzeLo3LyIUhmHXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587810;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Spam-Level;
	bh=JfAfK6AexJBv0eMpOXUuLnRxy/vddTvaZTzc5a/VcvE=;
	b=SR+Yl8n85ysszRSwl+jBKEM5apKzbvwR7ey5dIUCr42bt5i1PsN7MVX6qSWvYQkDJgY2
	 hP5vrsF2jtQcMgYiIu6hoPhN2oCTUnbJgIZZkhtLfsQ9Tga17t9nifpLYPoYWZY0v/52y
	 bTHFxnYcytb5Vhe3aOMhfANbZSi2dkmdZyY45aKAG8Txb+h09sTUJ1otJR4rFS/RRMZob
	 /VfDkvVj5FP7quEPS4iRkxM4Z5cnnWed8hxNjymo904qQDcPB++GJOSApKTVrmQ9JYrvJ
	 lQkNeiY42nhMhl2JkMuCDDtQci0o0ChNJFX2Z3qioI6H4R2vtjKyf6j2deq7XFFwoeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TlLMwlBN;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XndAHJT0;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TlLMwlBN;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XndAHJT0;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C40606A32E
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 09:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8C40606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TlLMwlBN;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XndAHJT0;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TlLMwlBN;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XndAHJT0
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 11C4222379;
	Fri, 18 Dec 2026 09:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797587802; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=JfAfK6AexJBv0eMpOXUuLnRxy/vddTvaZTzc5a/VcvE=;
	b=TlLMwlBNr5qx5TxhOZBirSKj1R73gKdouPx+QQO6NiDs3CA7gr8ohRAPZAbtY9VEUa4g6z
	jd6mZmNc2w2ApSvaxxWT5aO9FyJ7prkZmexOoAswdOylvNA5dKvGNCRXwv4qb+vMhLV1Ir
	scxyZaMagcQesK7V9rbZiwi4FsGU//A=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797587802;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=JfAfK6AexJBv0eMpOXUuLnRxy/vddTvaZTzc5a/VcvE=;
	b=XndAHJT0/q0Be7tJNKB/c+my/nBsadIIDVvZbA+tSECKPiEiKir88ESe0TKxs68HpfMI8x
	BO4wvQbcyKvnMQAw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797587802; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=JfAfK6AexJBv0eMpOXUuLnRxy/vddTvaZTzc5a/VcvE=;
	b=TlLMwlBNr5qx5TxhOZBirSKj1R73gKdouPx+QQO6NiDs3CA7gr8ohRAPZAbtY9VEUa4g6z
	jd6mZmNc2w2ApSvaxxWT5aO9FyJ7prkZmexOoAswdOylvNA5dKvGNCRXwv4qb+vMhLV1Ir
	scxyZaMagcQesK7V9rbZiwi4FsGU//A=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797587802;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=JfAfK6AexJBv0eMpOXUuLnRxy/vddTvaZTzc5a/VcvE=;
	b=XndAHJT0/q0Be7tJNKB/c+my/nBsadIIDVvZbA+tSECKPiEiKir88ESe0TKxs68HpfMI8x
	BO4wvQbcyKvnMQAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C6E041348F;
	Fri, 18 Dec 2026 09:56:41 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id xiXrLlkDJWsQbAAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 18 Dec 2026 09:56:41 +0000
Message-ID: <cfebe59c-0dee-4af0-8970-3f66e43ff135@suse.de>
Date: Fri, 18 Dec 2026 10:56:41 +0100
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
Content-Language: en-US
To: "lsf-pc@lists.linux-foundation.org" <lsf-pc@lists.linux-foundation.org>,
 John Garry <john.g.garry@oracle.com>
Cc: "linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>,
 "linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>
From: Hannes Reinecke <hare@suse.de>
Subject: [LSF/MM/BPF TOPIC] How to move forward with the NVMe/SCSI
 multipathing integration
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Score: -13.29
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.997];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	ARC_NA(0.00)[];
	TO_DN_EQ_ADDR_SOME(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Level: 

Hi all,

John Garry has put a lot of effort in implementing native SCSI multipathing:
https://lore.kernel.org/linux-nvme/20261108204733.557995-1-john.garry@linux.dev/

The overall idea was to implement native SCSI multipathing such
that eventually SCSI and NVMe multipathing could be merged.

But response to that patchset has been ... muted.

I would like to discuss if SCSI native multipathing is something
we as a community would want to do, or whether the current dm-based
approach is 'good enough'.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

