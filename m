Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87325606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 19:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKCjVl9+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtTST5sPfz3cKX;
	Tue, 22 Dec 2026 06:52:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797882761;
	cv=none; b=jX6Al6MoFn3t5YK3R1FgUrlmuNXsOj9DjLwhseOYa4igFSNsS2u+Jgj3njGV3tGuAWXNrUVoNF63SjvNsmFJK+VIMsy62IIJ6Xnc6H0fK0GrDhIj8gN8qDI8THyS97bd/5J5kXocNGAfNGaiqsCUxLhhN/9JFlEImq6i5Uik10A2Qto4I2PDCC5RHaJdX9fEehlTsNBp05hmjXyAhodVUoSuima6rBlEkF9r5RaDFNkLUCfQtiDANU4VowjBIlr5RgrpLvJ6JW4R/xLqsogPRep4qIvB1gW0m6B9zLyuQR7d/CeFV1iWC3VZPrKvo+nbEJtLBna5EypDUZRu6bXfUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797882761; c=relaxed/relaxed;
	bh=AWGnhN2aJcq5EU1BWNDIynxlyBNCiFyfQa/m9LulSok=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=g2GS9+uNk7iqz5XwTfMTqQKIaBAZlAJHutas1tzeOBUKm2V9NU0m5TSR0LoHRKFdEg15XmysOio7fEuHxnVbsapqtdWzWuCLmJHcNN+6ppxYznSKbFbjmo8Ww+/2U5SGnU3S7jHRSOZIsSAm+IxKa2M0SFWq4pEZR87R381HFQy4yPWgiZQfWZc8vGOYBYxAIhIQ3/GqQhqt4hLIYrb9ijuuidS6c2GTADCI/SWn+Dn4/Mb4FxTBdcoMRuXj9Y1JWCiB4eTYk9vHMFhKghVLR95zak5NhhFEx25gPSANFhzPVVsa6SgD3rcIywoQQ1Ye2UFOA5+KsZ7S8y7pJpCi4A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKCjVl9+; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102f; helo=mail-pj1-x102f.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKCjVl9+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::102f; helo=mail-pj1-x102f.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102f.google.com (mail-pj1-x102f.google.com [IPv6:2607:f8b0:4864:20::102f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtTST1jGLz3bbx
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 06:52:41 +1100 (AEDT)
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so15704a91.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 11:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882759; x=1798487559; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWGnhN2aJcq5EU1BWNDIynxlyBNCiFyfQa/m9LulSok=;
        b=gKCjVl9+SZkmTyaomdNLynZmRJYe1HP/kXJkD/Ye0Kiphk8GGUoKcSc5T3ktedhQ4W
         B9wEJ0AHqq+tcqm2prSQ37jv3aNJxbUdFEGYUVG9MiPCmnreyDF2GR4x75mhWSGl+oHp
         7+r4+y5NrU0iW8D8Fw86xd3un6/eKxBOZZTxUwP4XR/9C3HwohZfyAi/fCSkk6mM5K3R
         KCI9dTLZyHaF2osV5Ey4VuUusmolvHHXAzG8N1r7eM1N69SjQ1rzZ9rlhJihqVI8OMPo
         7VOxGCpxDLprfZ9TrA5AoirlkCzaD8ew6Y3vEMdGGwNjh6ik2Gf963wzpglFzOvB013q
         TdKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882759; x=1798487559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AWGnhN2aJcq5EU1BWNDIynxlyBNCiFyfQa/m9LulSok=;
        b=Wj23tD7k/8UmNtR073nvlz0R0FOq7n8ZpgIam7EdNI1XWiBYbqTRtlxogE90/vEe7G
         FV7ujYfhR5Ix3yvbfxmy4o5ypzJiuek8DPwH8BjI6TeY/57Fg0mrVTsE56Q4w60FWK0x
         dppMtlcEpmwFhNpmUloS0ptPZxIyEFLBXmVNnqBxL6cVCM+AbpRZuetpfbdXn5o1yxxo
         r5yOlaJzUS9asG4RkhPYAfGl3lfHBMLWjZLLpl9WU3gM9AHITdW4VXgdNlTCziNl4JQT
         3C6i0JqC/FKPqXhmXdozxGXH54l1MpQvFgRHAVGVLEe13ClaedFIdTTuQkPsSLWZaBOW
         sbyg==
X-Gm-Message-State: AB4q+uF3PNCp05dBDjgLil/Ytw88qJLT3mu+67H62NOlSaaZ/TuOvX6A
	Dqw4LZJyijmrAYr36oaKFXFYoXokWvuubIv2y0/oAK04DzOLSsk7bWoMQgH12Q==
X-Gm-Gg: AZFdTZcKV33IvVHrQEDpYu/MRCiGfTSV1ADG33byd0/J2pYFv9YusShV3YxH83XBDSB
	dM4u7MOxttP6CSUatBIgPanfDFzwdz+i5InVrhFnjG/4dMmcbBD7yR8k7qUGqdwNdHrVTU+suxc
	sjw9wWFPA6Cm/3tQ7SUpF03n7ZJmDzwFdZmulIy+rJ5Pi4By5TzSmOsNnzLlpjAri7oMuMOC5Nb
	hrUVoqZMBrzK/brQYa6clwzfKpr77Qmmn5zzPHMKX3d1fDGKCdtlDXCGFCHXUZWO8IoDGkPHVLF
	9AtAL7/AJHMrcCbRXqqHIrLNUt5zPC3QlEXZ5/lBQvlijKZimpqk3EhwZlY4DyMFgZs5gHwhLws
	k7HjUZ8Yno/pfE09hJUxuOwe8r0SVrXI0JPAi/csLbVX9sP9lzaIMId2ZzZ+Sv4cyjNP/XdLkEL
	XHkPt085MmgfSRUPkwjP4S7NEIrWP0hJlgUlFvtk1HYghZ5PseRgD7y0aOf02kV+tmo/abdWoCP
	TmMPy8gIxhEBTuvtdoRn6JW28CwYx0Cg/JQ5c51F66jrqQhRHy2TxLb6X0XFBC96Qke/3PJzR2r
	3ykNqHzKAh/zU0xmcKaM0PbNQiS+jtlQ0vQQxqkc2CxJNOrqwiJsPYr6
X-Received: by 2002:a17:90b:2d90:b0:3bb:8a5a:f7dd with SMTP id 98e67ed59e1d1-3bb8a5af8ccmr2942473a91.64.1797882758901;
        Mon, 21 Dec 2026 11:52:38 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:38 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC 05/10] pseries/papr-hvpipe: Check for NULL return from get_pseries_errorlog()
Date: Tue, 22 Dec 2026 01:21:15 +0530
Message-Id: <3e74c595f12d19b2ec805a3d50966e97d344de3c.1797881986.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797881986.git.ritesh.list@gmail.com>
References: <cover.1797881986.git.ritesh.list@gmail.com>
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

hvpipe_event_interrupt() gets the event log with the check-exception
RTAS call and then looks for the hvpipe event section in it:

	pseries_log = get_pseries_errorlog(elog,
				PSERIES_ELOG_SECT_ID_HVPIPE_EVENT);
	hvpipe_event = (struct hvpipe_event_buf *)pseries_log->data;

get_pseries_errorlog() can return NULL here which is then
dereferenced in the next line. Fix it by checking for NULL and
returning from the handler in that case.

Fixes: b48b6cc8c655 ("powerpc/pseries: Enable HVPIPE event message interrupt")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.c b/arch/powerpc/platforms/pseries/papr-hvpipe.c
index 0c40bdde45e2..08bc6ef655fc 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.c
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.c
@@ -616,6 +616,10 @@ static irqreturn_t hvpipe_event_interrupt(int irq, void *dev_id)
 
 	pseries_log = get_pseries_errorlog(elog,
 				PSERIES_ELOG_SECT_ID_HVPIPE_EVENT);
+	if (unlikely(!pseries_log)) {
+		pr_warn_ratelimited("No hvpipe event section in the event log\n");
+		return IRQ_HANDLED;
+	}
 	hvpipe_event = (struct hvpipe_event_buf *)pseries_log->data;
 
 	/*
-- 
2.39.5


