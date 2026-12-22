Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.3.219.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958209;
	b=Lzheb20Sixn7uGOKTRotHxGlesco7gszmFT4SXlNwpkscklzHcYSJRHISLuOAwLI8H+/
	 GDqWaht8vYViiRBbp1WVKih4ARQ8yfTzITS15z8mMJb5sR151QDzkBrOKsCdbIve2wGoj
	 /UZp9lkOu15oZEvF5KJ4mKUEf9YmR82R2lxtCOPM545J4PMS7WxNFidZpvpCH1AHyeibE
	 QAJQx7uubzj0FAwElDuYgW5iT+QEHohuIii7ufS7qcIvd6e2QcPfhTv0X8koOf/ucJVT2
	 D9dlPpdNI3EhqZrRmzYy8l0+xfR8VKVAC6vTonZ29U7y7KA12akkOZ5D1ofGo0K/ugQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958209;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:DKIM-Signature:
	 Received:Received:Date:From:To:CC:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Originating-IP:X-ClientProxiedBy:X-KSMG-AntiPhishing:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:X-KSMG-KATA-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=s5dC+3zQPhgaGZVGD6E0sqr36SMuWNaan6r+dDNTqto=;
	b=Uem0E2V8DX7gVfh2PGYE+SffCSWWdxV1qGLj3XbCJD4rAWsVrE6g1C7jaMv5LZ9SfkwH
	 bhoG0LaD1IAeduQyNwWd9h2gtGf0tKYnIYbbw027mCVvD/VvUOL192WwrvXo0/231MfhM
	 5nPnyPKoMZsfSTzKloySfsvA2ZLNuimuidvoA16+eZT1QfHMb23n2yXgVas2DGiwtOHbD
	 7lvSG/XEqPbb0rLrgJ1K+ZZnXv4y7HOGNMsAHon6cALbkT7ENnY6A/kUoHBbvgeD5cb6w
	 hB3kbFl/8OhiQur4pdSVtcbB1okYWXP5PbklZgJyGhpUzpkZ3Oy7/5UVMWgQJvu5+CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yadro.com;
	spf=pass smtp.mailfrom=yadro.com;
	dkim=pass header.d=yadro.com header.i=@yadro.com header.a=rsa-sha256 header.s=mta-02 header.b=zAWJ790B;
	dkim=pass header.d=yadro.com header.i=@yadro.com header.a=rsa-sha256 header.s=mta-03 header.b=uczGIjpI;
	arc=none smtp.remote-ip=195.3.219.148
Received: from mta-01.yadro.com (mta-01.yadro.com [195.3.219.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D37A4606A333;
	Tue, 22 Dec 2026 16:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D37A4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yadro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yadro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yadro.com header.i=@yadro.com header.a=rsa-sha256 header.s=mta-02 header.b=zAWJ790B;
	dkim=pass (2048-bit key) header.d=yadro.com header.i=@yadro.com header.a=rsa-sha256 header.s=mta-03 header.b=uczGIjpI
Received: from mta-01.yadro.com (localhost [127.0.0.1])
	by mta-01.yadro.com (Postfix) with ESMTP id 2ADA12002B;
	Tue, 22 Dec 2026 19:49:57 +0300 (MSK)
DKIM-Filter: OpenDKIM Filter v2.11.0 mta-01.yadro.com 2ADA12002B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yadro.com; s=mta-02;
	t=1797958197; bh=s5dC+3zQPhgaGZVGD6E0sqr36SMuWNaan6r+dDNTqto=;
	h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type:From;
	b=zAWJ790B1k9fddaTecFmhtqcsYp4HMmh9T99Ew32lXW6Qom9CDn1RyBHCxCh2esTh
	 MZNAmoLgvEDGejvxSI2rx1F3EVYrATX6fYXjA0JlWwdugT0JhZYGEqkZjYyi/xg6TS
	 QiQPSLdVXWWzMtVJnjF5o3nYT2KGOtypDN/vlv13Cx31Zc6G9WI5nVXqEfCvtNxe5Q
	 ympt2fFUkvejg4p3vsC+oIsDGe4jC+qDr7EYSybY3LcZOV1oEWqCVnZemPV0DKefDw
	 j2+rYvt0eH1ryvzGZkW2w6bvIB4nrGykIgGSTSOHx+ZxlcPCr7G5jHVgBjg9zJjH0a
	 UaKNlDUiVyG2Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yadro.com; s=mta-03;
	t=1797958197; bh=s5dC+3zQPhgaGZVGD6E0sqr36SMuWNaan6r+dDNTqto=;
	h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type:From;
	b=uczGIjpIuAG1Bh/nFa5b7GLhhakBqNgDnu341N7uscmtravEzZe9BpDFevnJ68jGj
	 JyyoUthJyoYyOeWr2+WG/FovT2M2DQB7vZim/iDHuUh2ZLRg8IVWmGplMM/JLALpDa
	 jtcHhw0bCqN/mUXkxj1gr4fAjgP1h62aJOO8nm2eMqPSqP+hxPLMTDX1DoUAc9TRGb
	 TF+vYxm051a6FqXuNK4BfDZHUpHdkoDIopBHrORsKC3ARea56iwI++6pk3AWLl/TaB
	 JRT9LuhBcqKJ840fQgAo8wGHKVEV/VF5drXWe08L54FFtpM/3T5NRnpkxEVXN8sPVp
	 mBR764m4VnsNg==
Received: from RTM-EXCH-06.corp.yadro.com (unknown [10.34.9.206])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mta-01.yadro.com (Postfix) with ESMTPS;
	Tue, 22 Dec 2026 19:49:56 +0300 (MSK)
Received: from yadro.com (10.34.9.246) by RTM-EXCH-06.corp.yadro.com
 (10.34.9.206) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 19:49:58 +0300
Date: Tue, 22 Dec 2026 19:49:51 +0300
From: Dmitry Bogdanov <d.bogdanov@yadro.com>
To: <sashiko-reviews@lists.linux.dev>, Sasha Levin <sashal@kernel.org>
CC: Sasha Levin <sashal@kernel.org>, <linux-scsi@vger.kernel.org>,
	<target-devel@vger.kernel.org>
Subject: Re: [PATCH AUTOSEL 7.3-6.1] scsi: Revert "scsi: target: iscsi: Fix
 hang for aborted WRITE_PENDING commands"
Message-ID: <20261222164951.GB19520@yadro.com>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-121-sashal@kernel.org>
 <sashiko-outbox-282176@kernel.org>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-282176@kernel.org>
X-ClientProxiedBy: RTM-EXCH-04.corp.yadro.com (10.34.9.204) To
 RTM-EXCH-06.corp.yadro.com (10.34.9.206)
X-KSMG-AntiPhishing: NotDetected, bases: 2026/12/22 16:32:00
X-KSMG-AntiSpam-Interceptor-Info: not scanned
X-KSMG-AntiSpam-Status: not scanned, disabled by settings
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.1.8310, bases: 2026/12/22 14:57:00 #29032297
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-KATA-Status: Not Scanned
X-KSMG-LinksScanning: NotDetected, bases: 2026/12/22 16:32:00
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 5

On Mon, Dec 21, 2026 at 05:42:04PM +0000, sashiko-bot@kernel.org wrote:
> 
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] scsi: target: iscsi: standalone revert hangs
>   target_put_cmd_and_wait()
> --
> 
> commit edfc75ae91297ba261546e930fc80b1655da3402
> Author: Dmitry Bogdanov <d.bogdanov@yadro.com>
> 
> scsi: Revert "scsi: target: iscsi: Fix hang for aborted WRITE_PENDING commands"
> 
> This commit removes the target_complete_cmd() call from the aborted
> solicited Data-Out path in __iscsit_check_dataout_hdr(), reverting commit
> d5869dae5080 ("scsi: target: iscsi: Fix hang for aborted WRITE_PENDING
> commands").
> 
> Link: https://patch.msgid.link/20261027180123.13163-2-d.bogdanov@yadro.com
> 
> > diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
> > index 124ff269b8e75..62ada3a52210e 100644
> > --- a/drivers/target/iscsi/iscsi_target.c
> > +++ b/drivers/target/iscsi/iscsi_target.c
> > @@ -1533,10 +1533,8 @@ __iscsit_check_dataout_hdr(struct iscsit_conn *conn, void *buf,
> >                */
> >               if (se_cmd->transport_state & CMD_T_ABORTED) {
> >                       if (hdr->flags & ISCSI_FLAG_CMD_FINAL &&
> > -                         --cmd->outstanding_r2ts < 1) {
> > +                         --cmd->outstanding_r2ts < 1)
> >                               iscsit_stop_dataout_timer(cmd);
> > -                             target_complete_cmd(se_cmd, SAM_STAT_TASK_ABORTED);
> > -                     }
> >
> >                       return iscsit_dump_data_payload(conn, payload_length, 1);
> >               }
> 
> [Severity: High]
> Does backporting this revert without its companion upstream fix leave
> aborted write commands stuck in target_put_cmd_and_wait()?
> 
> When a LUN reset aborts a solicited write in TRANSPORT_WRITE_PENDING state,
> core_tmr_lun_reset() holds dev->lun_reset_mutex and blocks in
> core_tmr_drain_state_list() -> target_put_cmd_and_wait() until
> se_cmd->cmd_kref drops to zero.
> 
> When the initiator sends the final Data-Out PDU, __iscsit_check_dataout_hdr()
> stops cmd->dataout_timer, dumps the payload, and returns without setting
> *success.  Because *success stays false, iscsit_handle_data_out() returns
> early without calling target_execute_cmd().
> 
> With target_complete_cmd() removed and cmd->dataout_timer stopped so timeout
> recovery cannot close the connection, se_cmd->cmd_kref is never released
> while the connection remains open.  The reset worker hangs indefinitely while
> holding dev->lun_reset_mutex, blocking subsequent LUN resets on the device.
> 
> Backport the companion patch from the same upstream series (removing the
> CMD_T_ABORTED early returns in __iscsit_check_dataout_hdr() and
> iscsit_execute_cmd()) together with this revert.

Completely agree. That revert has no sense without my second patch from
my series. Precesely the second my patch is a subject to inlcude to stable
branches, the first(revert) patch is only for the branches where it 
(d5869dae5080) already exists.

BR,
 Dmitry
