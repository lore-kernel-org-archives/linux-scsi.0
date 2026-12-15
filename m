Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332842;
	b=FsXnNbafLG2J8pyXaut9J67CuZ3c76CcuUinz+3ct7VyMlK6dqNjEo3RLUeDc85ri0DR
	 4zkIxovAGn0M0BY04PstLbnDoEq6y5pGkwWLsBrxkLa8vTwZRGL93lVKpB73IUtgp2ObL
	 ivLRHTzsrH9SEGcD2FjW3mPg0jWbWb1h9DFdaWJbz3i6BqojdbXSdNdrB+irbK6ItZCaO
	 Zl6uiJ/gKp6+9OoY10maxyaOb5GxIILu7ZSNG30970mBbwGyLLi/i39KlDAvaL7rbFOpj
	 YS/4vy+n6DMShBnERyJYQ7ry+LuORuIraQBn7E6of3pZkHz00kIkEJvLdRqVwjMS/tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332842;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 Organization:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=5RlmK7w3VXBOlT8L/aIW2fzdR4bFtgWDBvPCWKMMSts=;
	b=IbpVXygq/VRYwvU8wvbG1DX5D8QGKQNQ4L7MS15RlTBTF3cVK+Rh3X4bhy01Gfve0OUk
	 n6W64aK6hzviWGRDwLJmYDonX8puyw28flaQbD8oPZBS/f261t/PM0EsjDYaJx9mZPOSP
	 ry+bHAiiRrZefOveQOwMhXDE7JtuikKgOao7zqmAg7UT1XU/4zPfez49f0vCXEUumE2dX
	 Ovq8lLpwjKYWBwGZ9kLiKMnM1wE8qU9xe6UHfHNHCNBSLlh4BYUY6GA1LG61jtPdGs8r2
	 YKC0bIPDKqSNs/qLLR+Z7xYDJBmgHvdeRhb3N3sZl65FY1My9INEJGr3BAM4MhdZqbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0X9uoRyx;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ve3BF00T;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0X9uoRyx;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ve3BF00T;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7388E606A31D
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 11:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7388E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0X9uoRyx;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ve3BF00T;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0X9uoRyx;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ve3BF00T
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 1428D1F385;
	Tue, 15 Dec 2026 11:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797332839; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=5RlmK7w3VXBOlT8L/aIW2fzdR4bFtgWDBvPCWKMMSts=;
	b=0X9uoRyxY9IFYF9PVobYPnMeHiBk+r8E4VkUo7PX1PhRiuWiCkMVfDPWrjTOOLBFGzFMhO
	vDQt/takrCphpRLYYlOzaRYGDuEFq6/rjtjbo6cZm5lXNWLeJIEczV4Za65RGZ6hHpr2cW
	iYjM4vk4ZWFhpoyDXiLLoO67RjizWCc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797332839;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=5RlmK7w3VXBOlT8L/aIW2fzdR4bFtgWDBvPCWKMMSts=;
	b=ve3BF00TBQz16qBcNkSygqM1Fp3b6ReXf5GVA2tzF8agaELQQlgOb9HJZixpwigJ3/ULYZ
	J7MTvLicra/tVaBA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=0X9uoRyx;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=ve3BF00T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797332839; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=5RlmK7w3VXBOlT8L/aIW2fzdR4bFtgWDBvPCWKMMSts=;
	b=0X9uoRyxY9IFYF9PVobYPnMeHiBk+r8E4VkUo7PX1PhRiuWiCkMVfDPWrjTOOLBFGzFMhO
	vDQt/takrCphpRLYYlOzaRYGDuEFq6/rjtjbo6cZm5lXNWLeJIEczV4Za65RGZ6hHpr2cW
	iYjM4vk4ZWFhpoyDXiLLoO67RjizWCc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797332839;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=5RlmK7w3VXBOlT8L/aIW2fzdR4bFtgWDBvPCWKMMSts=;
	b=ve3BF00TBQz16qBcNkSygqM1Fp3b6ReXf5GVA2tzF8agaELQQlgOb9HJZixpwigJ3/ULYZ
	J7MTvLicra/tVaBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A55B41344F;
	Tue, 15 Dec 2026 11:07:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id xMFqIWYfIWtaDQAAD6G6ig
	(envelope-from <jdelvare@suse.de>); Tue, 15 Dec 2026 11:07:18 +0000
Date: Tue, 15 Dec 2026 12:07:17 +0100
From: Jean Delvare <jdelvare@suse.de>
To: open-iscsi@googlegroups.com, linux-scsi@vger.kernel.org
Cc: Chris Leech <cleech@redhat.com>, Mike Christie
 <michael.christie@oracle.com>, "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
 <mkp@kernel.org>, HyeongJun An <sammiee5311@gmail.com>, Ales Novak
 <alnovak@suse.de>
Subject: [PATCH RFC] scsi: libiscsi: Workaround invalid sense buffer length
 from NetApp
Message-ID: <20261215120717.03d31ace@endymion>
Organization: SUSE Linux
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.50; x86_64-suse-linux-gnu)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	HAS_ORG_HEADER(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[redhat.com,oracle.com,HansenPartnership.com,kernel.org,gmail.com,suse.de];
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 1428D1F385
X-Spam-Flag: NO

With the fix for CVE-2026-74557 applied (commit 98b87885de4b, "scsi:
libiscsi: Fix stale-data leak into the SCSI sense buffer"), we got
reports of failures to connect to some NetApp targets. These targets
return a sense buffer where datalen == senselen == 43.

While the proper fix would be on the NetApp side, this is still
perceived as a functional regression caused by a kernel update. Also,
deploying the fix on the NetApp side could take some time or even not
be possible on older models.

So we suggest detecting this case, clamping the length to the right
value and reporting the problem rather than plain rejecting the
connection.

Signed-off-by: Jean Delvare <jdelvare@suse.de>
---
 drivers/scsi/libiscsi.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/drivers/scsi/libiscsi.c
+++ b/drivers/scsi/libiscsi.c
@@ -918,6 +918,13 @@ invalid_datalen:
 		}
 
 		senselen = get_unaligned_be16(data);
+		/* Workaround NetApp bug */
+		if (datalen == senselen) {
+			pr_warn_ratelimited("connection%d:%d: Truncating invalid sense length %d to %d\n",
+				conn->session->cls_session->sid, conn->id,
+				senselen, datalen - 2);
+			senselen = datalen - 2;
+		}
 		if (datalen < senselen + 2)
 			goto invalid_datalen;
 


-- 
Jean Delvare
SUSE L3 Support
