Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786021;
	b=T8GgCvPgzRpaDNg7m+F1BcE/1Ct1dTtklHeeNhBbx0pYMAJKRvySFWsZjSL4tTpo1yLs
	 WX5BFIVpyWJ9hYgIqLw6E+BP4N73H7Vh/5IPo9hNZP0lMkltddoqExmFis7FE5iZ42xGl
	 0c17QCFqZOY0SIXS9IQRXQRRce3WUdSgU8xa8i3Lr6dCT7NJGbsqbtKRonM+3gB/alHcI
	 F/1sfFRPVkrY+9Rg+xKEru7u6ohRxfJpNvejP9keOWzqVMiKDU2AWQ9ncQPQym+H9xzgk
	 32z1l484+cH9W3TcyvVeAVjSJ3JCCchMBu++7ME+O7hjRWCiOI3ArWQVwOrzOqpbxRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ELFdIb0MU5jnuhxZwvIv21oE6UmKfa30xHrDOSFYQmk=;
	b=hcQgbHTAhwmTxm48f5aSyi2a/HhhrhzAZDtghliJ00fOsWbRvx7OkWR7tbqEru6bOy6s
	 m6eX680st6QqrpHOkH7pMZMd5SxB3sOONyziiXu73kRrQAyCBdTboP8lZl+fzGyiszV0w
	 MXp7WAdRGFVBuZgrK4K2yJk2ebxaIfKwpRumw63/qAQNl1+XY0+H1Yl/bmiu3rYP384Kp
	 KHFpKp7Of1zTndkzqx2nh69wyCe4iuWDaBHlGcrSX+wyWtX0ZoM+xNu2F0mm9u23L2VET
	 7VOh9sUJUKZpiQ1TDcTGjIBACouLvwFBfV/WIOCn5EszxFBptfPrOQkrKxaYru6S+zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GFH+zf/R";
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5CA3606A333
	for <linux-scsi@vger.kernel.org>; Sun, 20 Dec 2026 17:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5CA3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GFH+zf/R
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-866668b9765so97548a34.3
        for <linux-scsi@vger.kernel.org>; Sun, 20 Dec 2026 09:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786020; x=1798390820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ELFdIb0MU5jnuhxZwvIv21oE6UmKfa30xHrDOSFYQmk=;
        b=GFH+zf/Rp9ISQUp6R7Qq7uOHkfT8W1VaTPUO7/f/trTzCHeJZxk9yIQem9fBkCFeTq
         qO92A+YKcImm7BI8vK67v1xU8qZJoCnalr7KCMSwKWNlqy8zQBqQAbrB9B+aSSxl64XD
         THsLyGtLesw6vL4YJaZ4JWS/TJz+zGZYJwQu28zzTXVPmVYRG25YUrDs9O2POO6DB3yX
         rkbRBugch7og1l7G0E1iJB3WTSzviVwltNz+ZMefnUaExOYuSYTY/XOl7a/It75IzFjl
         kZO8FicI9Foua5r+VDjHL6+IApKi0LgARABDmNOZyhX6lBiGhxFPuXDo04Z92eX+DiIh
         va1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786020; x=1798390820;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ELFdIb0MU5jnuhxZwvIv21oE6UmKfa30xHrDOSFYQmk=;
        b=ZNE90T6DFN4Nwisp0N1BKEFneMrmmIe6gP1GaV6hQuTQOHEc+Q2MYWIhwNFUVvK+1+
         bRKWejSS9ozC4d9UWLmQobgf0V4IHMOWnTLVyEcVKY+bOJYbsjwY5lpUgtvGudX3Ihji
         evUMtjASCuueS0OQdClDkwmjaj/GQ5tBGsvjMWPiKDRLlQiRU+BOt0ynE0FVp83j7cit
         HEuKqCJ8zJy2mSEVIWO1p0hc8iel/KtQNsLsuqk79Dfc4cH+D9U15tf7OXErLxScOcwU
         JrioXcUEqi1TQNyAQytTcejGUxt4rEySvPCYQvk+1yKtgZqiutYSEfow+9ks8i6ayeQ+
         SAIw==
X-Gm-Message-State: AB4q+uGfpe/i5mjcAIa33/U5c4Iv2ILM9n3mRx0Av9Dq62ylPXd2Iwuv
	kbeY3nYWS3rphoIA54Kk22sf0I9f0cdyISTFxM1WlAfv0kL8uxBaSidm
X-Gm-Gg: AZFdTZc1uyystcoecyWo00ht64ddp4bzycCffmZNFkPhblAt9/ER1MF6PzTPtUbVksk
	X5S+nNabOhojIbNEph0mnOrSgb6bVe3NkywWAOeYs2mM2qz4hlbOrWfmDTIEtrB7PBLJ8k4IjeP
	PlbwXuQoL0Q0LLJj4GLPU8C4IbWpnhsnUqi6mC+oo6iItU64eTGijkC9ggFa8a/l1BVs1kA9h6Z
	Te34u2hUPRXsUHgqzfGJTgHGHrXAlHh8oDOyoT6hePhN2o1lxfo/SU1+4DZo1wTpCNtbwPsRq7m
	HdxTZ2dH0VUOua1Xbvgiqr1/uG3TLsUZEHjMolvguOktFaI3qXT+qDBei+J+vYlskL4ant7vZDI
	5ZUHsh6EWqNQpy8T0SKkTHY+4DoIcECgjeyJwRk+yVFnqVsgXGtAMMOGSmk3TGG+ic7wXLoYuUL
	Dkgm7IWJinNglZV+IK7oJzfYl55eT19HteQwYNh4cC25/ICXj8RTjtCE7s1mCxYo6Tt+cZ7OmWb
	cpXrNqG7rywXsnh3ZEMZWJCRwQUVrvI8za/IgH2hQr+i1PTH1Dbp0s6iGXyy0ejyrBUT3v1AH0k
	lGmjnLuLWalLK1ozro7p6IxF0OnlJQapDzWRQ0SJffSgJbSQ1AGG3luYFgQDinkOSpQU9+r6xWF
	+gv4Tu7E9HmcK9ZjdEXGNyluV
X-Received: by 2002:a05:6830:230f:b0:862:c6cb:2e09 with SMTP id 46e09a7af769-8664e8c5286mr3300336a34.13.1797786019771;
        Sun, 20 Dec 2026 09:00:19 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665512736dsm3662751a34.22.2026.12.20.09.00.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:00:19 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Ketan Mukadam <ketan.mukadam@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Lee Duncan <lduncan@suse.com>,
	Mike Christie <michael.christie@oracle.com>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: be2iscsi: Fix unbalanced BH disable in beiscsi_eh_abort()
Date: Sun, 20 Dec 2026 17:00:13 +0000
Message-ID: <20261220170013.3834399-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

beiscsi_eh_abort() takes session->back_lock with spin_lock_bh(). When
iscsi_get_task() fails because the task is about to be freed, the retry
branch drops the lock with spin_unlock() instead of spin_unlock_bh()
and loops back to take it again.

Each pass through this branch leaves bottom halves disabled one more
time, so the SCSI error handler thread returns from the abort handler
with softirqs disabled and goes on to code that sleeps, such as
beiscsi_mgmt_invalidate_icds() or the next error handler step.

Use spin_unlock_bh() on the retry branch to match the spin_lock_bh().

This was found with an experimental script that looks for a lock
released with a call that does not match the one that took it. We wrote
it for a research project that turns review feedback on earlier kernel
patches into search rules. The hit was then checked by an AI code review
agent, and I confirmed it by reading the code.

I have no be2iscsi (Emulex OneConnect) hardware, so the path was
exercised in a QEMU guest on v7.4-rc7-58-gdb76e4b3b62c, by a test module
that calls beiscsi_eh_abort() for a command whose task has dropped its
last reference, and clears task->sc from a timer 100 us later, as the
freeing of the task would. The handler returns SUCCESS with bottom
halves disabled once per retry (17 times in this run), and a
might_sleep() right after it reports:

  BUG: sleeping function called from invalid context
  in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 77, name: insmod
  preempt_count: 2200, expected: 0

With this patch the softirq count is the same before and after the
call. Not tested on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: e1c6a7ec1429 ("scsi: iscsi: Remove iscsi_get_task back_lock requirement")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/scsi/be2iscsi/be_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/scsi/be2iscsi/be_main.c b/drivers/scsi/be2iscsi/be_main.c
index cadcaefaa8a5..fcc38d47b497 100644
--- a/drivers/scsi/be2iscsi/be_main.c
+++ b/drivers/scsi/be2iscsi/be_main.c
@@ -240,7 +240,7 @@ static int beiscsi_eh_abort(struct scsi_cmnd *sc)
 	}
 	/* get a task ref till FW processes the req for the ICD used */
 	if (!iscsi_get_task(abrt_task)) {
-		spin_unlock(&session->back_lock);
+		spin_unlock_bh(&session->back_lock);
 		/* We are just about to call iscsi_free_task so wait for it. */
 		udelay(5);
 		goto completion_check;

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

