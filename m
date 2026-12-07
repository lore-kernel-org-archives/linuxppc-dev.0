Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC46606A330
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 21:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVt4H7Eq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjvlr5Vtpz2ySm;
	Tue, 08 Dec 2026 08:06:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::834"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796677576;
	cv=none; b=PJ8qie0N2C1PDSExjlMnNW5fT3rAth0u6Jr09I7NI7CBUVvtol3IL5OSk/cTs2OOf8p/b+nye4L+6QN7HyROwPJUt355KHHTchRNVGJ3JZ5yks11AHbS2/eLM6pt47MCNlsm9zAYtwspI0OvO/vVUnQ4hHGBLKjj8AMrRFoRT91zHq3jlmILh7BkgeYmMm8GDAaXDukfG+E3Y1y5vDMHVs/zMZbvENUrAEoiokcIffPq4WhWoMM7DFXnT2JUSIdka32wdAlUhzpnIKF1mU7wTlJAmU1B9DqJJNVOypGkEBHnSiEdh/2mAUdUMIUwAWg2eqOuHU1GlfP3pIwLuxe1Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796677576; c=relaxed/relaxed;
	bh=XWEnN7t/qpf5LrwwKlGgvFYk9/eCzGzMJwGNAXU6Ei8=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=ihfoxgzNP0+vGjvjJCcPKU5X9kePNHns3EAHI5483eDEw65yb+xVSaW7t3ltNoU6pj/wh95CEuebxS18eLqGkqh4wHPVouO9rr+5yZ+EYp1RGyywB10hoT94OPZdoT63xD/5TIJKCFLwAn+sXCo0SFZ/LkgqCbp+E7yeIXSkHcjY4Azj5hNJy0OiBmk5c5w5iiQgJzlHlS/8zdfDWXH4g+Xhrdsil3ctfx4oOsCBMyICpVvjLBycbaB3xlQg22gMbUNx21dLJElbKBCPXXl34eVNC9PqOr/BgbfPOY4h/1IZQnJ6j/HILnIjYjaiQqt3LB2bvIQeNKCBI3YfVBfHIw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVt4H7Eq; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::834; helo=mail-qt1-x834.google.com; envelope-from=evanfengff@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVt4H7Eq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::834; helo=mail-qt1-x834.google.com; envelope-from=evanfengff@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-qt1-x834.google.com (mail-qt1-x834.google.com [IPv6:2607:f8b0:4864:20::834])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjvlr0nZzz2xLG
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 08:06:15 +1100 (AEDT)
Received: by mail-qt1-x834.google.com with SMTP id d75a77b69052e-55ade1de0b4so39768621cf.3
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 13:06:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677573; x=1797282373; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XWEnN7t/qpf5LrwwKlGgvFYk9/eCzGzMJwGNAXU6Ei8=;
        b=RVt4H7EqhMhC6l2XxMiuGiU5aWGq+zIlhZZlBWmevbhqy+73GtFx7ft+koMkndIr2j
         GL4NyURWpoJvNqYwLvruKk/T2Fa5YYkjuymO9x6+cMjw1RSdkwpbTpoyQcemhWbqwTs6
         z+s7cGZ3ujiHVNcxcZrGHEBG45RPGJ36SaTfMYKBcG1PzKJKZY2bop1YSB0sl9Q9v4F2
         LBLNQsPVjkGHDsO6iKG2LGdLLtwi4J8u8FPLLHMlox74I0w0/adHuTNPBK6iTYKCas0y
         8R07iZHRsoAw5oVR9zsA+M1iwcpOw6r4rwx8EcgJk31KVU9Z7QrCK9bGu9uKRKB5zV5F
         cY8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677573; x=1797282373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XWEnN7t/qpf5LrwwKlGgvFYk9/eCzGzMJwGNAXU6Ei8=;
        b=y+ysP/YrJ+k+LplN10T3duoVusOafrbuXz6tVrDHhn3Rn3rcEKMkAprbXNjTH2VDb8
         xiI8ouXRDxIJcowyGZ8/dIJYAl2/XrTWL0y7UK3qlc1Uoaodt3VtllwvBgCkAw9QUJSQ
         rGzkWZNr62uYao0uG1S/UMl+Mr6OpxH1PJ1RXG+0ssE1S0HBxNgb4DLwJtoFnlRp5fQQ
         Xab8A+TuQMCDxU3GH2FAa8WdUbs4AMwXtqfKyjsNlaX+GMYFFrRIOEDuiIrmDvfX0lDI
         BaTgfr4aHlHVdcspq4a6oIjeHEYT0cLltitNdlB0hi53FueaQ6Fbtm/WZDKh0dxOK0iM
         vvfg==
X-Forwarded-Encrypted: i=1; AL+hErEBerNGKjSc+czWfJb3Q8aSrSaWk1FKPv31fpcgcDGYZlGTB5gspuxMUrqBlki4uYbLWphMIA4r22cEYCk=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/Y2FtpK27Ik50FM2qsSgebsfNKCr4zxHIrKcJcmf7zWNtT9ND0
	uJY5Cea5ZLHN6M1lJgQUPPe3pCrNh+3ALtFvzdSWUQ2Voap3R2KIe54r
X-Gm-Gg: AZFdTZe2GLZ8NtlLW10YX3hbZnjQo/y8aZ/aaLoNR/xWlLD2vwaSKiT7NbDu4Nlnafn
	yKUNGnQfkSrF6e3JAE7Hbj5Krt7xcmE9BVfnIvv5mctlnOAToZYxNwXpSjonxFFlGNsisjovl06
	FFVCDGUPf4AVyNUKCqKA577RgztVjBDo4AftDlfUgFv+qOkzfS1nxo+JTuKAOykTvDJRej+SKSG
	ZM+t/AM5Fxfi7xrOW246KgrVkbmFt+uyYoxWcz8PyUk6kuuMGCcYdrIvdNSV5PkDATc/h4nMX6q
	QWX0rFNLTeaTqL6VsGjyhGEfMYBOKV23hZ5Fwun9o+TtI9Y81Sg0ymU9/wDWZK7OhA6gkz3NpXL
	QNmQDvU03PHuOJQhnxTaBCatTf1TX8qZVxun80fvqSTF6TWKcI64WoHkjKxz3x7yWA6dqz7H4SS
	rDO7b1qLjByNrrRniJHI4InOiLBlK6dEhn2UM25ettJbR1+tLANq7dJPGMb96h3G6p7V3zQi1Lw
	2S1gM9lvO1VSYJs8G7u7I+fbhH07a8uc9bFMRmxRJaLCfSDnjj7fDM/BKaVo2c9e0rEKRxCKctt
	NtfbTs3kyv8RL04CoJdAmEGvTY2/9Q0kh22mbJHV8SuLORpZHCavDPDF6Wb3OkNTp15T1ztkuzG
	V8WBcXA2p1+UAIpEYpDZ9IivfwLL31BEenWJJS+fHOHBpsLonYRJDweT8AOSR
X-Received: by 2002:a05:622a:58cf:b0:55e:30df:da8d with SMTP id d75a77b69052e-55e38d623e8mr163583701cf.35.1796677573430;
        Mon, 07 Dec 2026 13:06:13 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e2de8sm99716846d6.3.2026.12.07.13.06.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 13:06:13 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v2 3/3] rethook: link the node before replacing the return address
Date: Mon,  7 Dec 2026 13:05:34 -0800
Message-Id: <20261207210534.47295-3-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261207195038.15302-1-evanfengff@gmail.com>
References: <20261207195038.15302-1-evanfengff@gmail.com>
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rethook_hook() replaces the return address of the probed function with
arch_rethook_trampoline, and only then adds the node to
current->rethooks.

A stack unwinder that runs in between, from an interrupt or an NMI,
finds the trampoline address on the stack but no node for it.
rethook_find_ret_addr() returns 0 and the stack trace ends at the
probed function.

Fill the node in, add it to the list with __llist_add_ordered(), and
only then replace the return address.  An unwinder asks for the node
only when it finds the trampoline address, and by then the node is on
the list.

Fixes: 54ecbe6f1ed5 ("rethook: Add a generic return hook")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 kernel/trace/rethook.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/rethook.c b/kernel/trace/rethook.c
index 0ccb4b7c76d7..99649c9b4b3b 100644
--- a/kernel/trace/rethook.c
+++ b/kernel/trace/rethook.c
@@ -197,8 +197,8 @@ NOKPROBE_SYMBOL(rethook_try_get);
 void rethook_hook(struct rethook_node *node, struct pt_regs *regs, bool mcount)
 {
 	arch_rethook_prepare(node, regs, mcount);
+	__llist_add_ordered(&node->llist, &current->rethooks);
 	arch_rethook_set_return(regs, mcount);
-	__llist_add(&node->llist, &current->rethooks);
 }
 NOKPROBE_SYMBOL(rethook_hook);
 
-- 
2.39.3 (Apple Git-146)


