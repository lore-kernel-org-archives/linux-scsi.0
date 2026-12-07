Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605852;
	b=G6XBbluUbt2sWeCkP8Tdzptp34FiG9yW10RoipCnnJAwHyuGLn7DNz3gkr2KuyJQaF+l
	 8KCtZBgrVCQyoxzZ2vkvQFzz66J8wCC088Ni6Zz70f+7JiTFGyCsX3q5UpttFxn5SJNxY
	 iaIU9xphICp08+pCaHXj3KxPirWHcysYaF7ArxEM5bNqZW/nX7L9VwdScxcmz4UwMgCn/
	 xGVeFtuJ6bwITb83fsHC+Lydi3E8/JuB501RbSIjfr0Y49Q1Bbt1Idyv4IhPvF+U+p7x0
	 mDXM9VKultW/3WILAk1eYMg8Qv5207U30ZRk+IzKTHaWQYTe81/9rtpn2fRIuYDEeCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605852;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BfDz8s9XmxivKQScHXV5lbMA+vXHPrz0dHfOEc6LodI=;
	b=DiGNtNY3Qql21Qa2HDCbUz/w+c5KL16mQtLmyZUh9vospta40Snlmb9fVLS0gla8hQOe
	 fljD5rEGXaGhUesLnY3W+iM/hjmmdFAkF0CsuI7H7YL8QxvW8inAlmyUXg3f3Nv/63dd3
	 eaHluT+a3U6yeDvoQmnKFkZpcXoxLOG6Ra7Y9JGPB04b1gqkQRZmFayespQdPrPPIUo2c
	 helFyfgHUYQJXFuTL0/ZDXoAWpC7LzhRpO/Op3a1h7P5vPR+MLV2bwL943PqxXs2Z0K0g
	 udLBPKTqwVZ796cFrzS9YMS3hi2KZusgfBClYQVYSxa+5JNzniqQLQnK2kZ+oDed+YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Ii31OCBQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38732606A31F;
	Mon,  7 Dec 2026 01:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Ii31OCBQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CA2F1F00936;
	Mon,  7 Dec 2026 01:10:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796605851;
	bh=BfDz8s9XmxivKQScHXV5lbMA+vXHPrz0dHfOEc6LodI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Ii31OCBQVU5ERbfFnt74+YCu7IqkkTGQnCwvAM4FyXGUBgIPkjnHqF4Prhnv13KbM
	 rX5seYg0IYewW9AJmqRSXP9LcTm/FYFwiPDefWK1QF251v9S5zhKCScugOab215S8U
	 X7SaWLtWeJsO2igVd1VzM/vHB6MoUuH5v/rFtBoI=
Date: Sun, 6 Dec 2026 17:10:50 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Jyun-An Chen <jun930436@gmail.com>
Cc: linux-kernel@vger.kernel.org, Nilesh Javali <njavali@marvell.com>,
 GR-QLogic-Storage-Upstream@marvell.com, "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
 <mkp@kernel.org>, linux-scsi@vger.kernel.org
Subject: Re: [PATCH 0/2] lib/btree: fix two bugs with key 0
Message-Id: <20261206171050.cee7383acdb056f08e8481fa@linux-foundation.org>
In-Reply-To: <20261205230723.96179-1-jun930436@gmail.com>
References: <20261205230723.96179-1-jun930436@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun,  6 Dec 2026 07:07:21 +0800 Jyun-An Chen <jun930436@gmail.com> wrote:

> Unused slots in a lib/btree node hold key 0, and inner node keys can
> be lowered to 0, so key 0 is not handled correctly in two places.
> Patch 1 fixes btree_remove() of a key 0 that is not in the tree, which
> drops another entry from the tree and can write in front of the node.
> Patch 2 fixes btree_get_prev() wrapping around below key 0, which makes
> a btree_for_each_safe*() loop never terminate.
> 
> The only in-tree user of lib/btree is qla2xxx, and I could not find a
> path there that hits either bug, so this is not known to fix a problem
> that users see today.  Key 0 is a valid key, though, and these fixes
> keep a future user of the library from running into them.
> 

Thanks, I'll merge both of these.

I pointed $LLM at this and it said stuff.  tl;dr there's a possible
runtime impact on qla2xxx.

The best plan here is to migrate qla2xxx to Xarray then remove
lib/btree.c but while btree is present we should support it well.


: I think qla2xxx can reach the first one. 
: tcm_qla2xxx_clear_nacl_from_fcport_map() does
: 
: 	node = btree_remove32(&lport->lport_fcport_map, nacl->nport_id);
: 
: without looking the key up first.  nacl->nport_id is only assigned when
: tcm_qla2xxx_set_sess_by_s_id() inserts a new key, or when
: tcm_qla2xxx_update_sess() sees the s_id change.  If session setup finds
: the s_id already in the map it replaces the entry and leaves nport_id
: alone, and that is 0 in a new node ACL.  Then this is a
: btree_remove32() of a key 0 which is not in the tree, and the entry
: with the lowest port ID is dropped.  I have not shown that this state
: occurs on a real fabric.
: 
: btree_update() has the same problem.  For a key 0 which is not in the
: tree it matches the first unused slot of the leaf, stores the value
: there and returns 0, where it should return -ENOENT.  With keys 1..5 in
: a btree32, btree_update32(&head, 0, val) returns 0 and afterwards
: btree_lookup32(&head, 0) returns val.  Checking bval(geo, node, i) as
: well as the key in that loop fixes it.  No caller in the tree does
: this.
