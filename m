Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65EB2606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KBHiR/4b
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtrqg1MBNz3cVt;
	Tue, 22 Dec 2026 21:25:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797935135;
	cv=none; b=GTp4gvHzvofPkao9/Gf5sDAocS+I+c3SWZBbXkzSKmnslUFrEcK1QLIzKB1VM4LYwFvZAqP+PpSwd0iEUEoxp1/8JoZW1F/C0L4y+KvVxpld3TejA5W7IPuXAJaoOaGNv3wH5K/iHS4+4nOehBL1aziD60hbAyerqwCyN1cmXHLyZyh/U7X49NnQuHghlL+9uFua/eIbXGCsJERW9uMTnwkroGPmTkGOl3W+P3Enw4Hz+61TSjNCErl6UMKaz8y3wykF0o/ukoVUkob7Fo7wU4zUuRagkV4xRKtxrxXqQrQtiY6m06lu8XsBEg2/xtSRu/IK340zw5/EEPTJ60TkGw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797935135; c=relaxed/relaxed;
	bh=grBXh75pw18ppX1st2mxEcrUEs5MeY6r1/IAefm7WcY=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=H6Q80vW18oN/V9KCixlpbfJtUEwZCqAOG+/EHkzHmx/zzmee0V1eDJSY/CiYWoXP6dcEUWcxaKDT5c7uskMlqWsvVlpzAp9CMluHLcKpXDYMhcxF8FTdWtxF+Mv5o2S5JxWtiaCpwIdIESSnYhxXeXxeOC3TRjM63ZRBp/PxBHR9p/bVwHdhS6U9oxGlp8Ay2VEM1omzr9KzPwXZysokl1Tw9wOQBWsI3+JeAaqbnEGMomTIJTXqvfbI/ULMEYoGZZzm93ti8H9xrY8hOJWLa2Yv8tJ0qtIYE9vg41ygKhjp9vaWs3ZinRX/8I7T+xMXWpCV0qwDgnd12g6V3sCjAw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KBHiR/4b; dkim-atps=neutral; spf=pass (client-ip=209.85.215.182; helo=mail-pg1-f182.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KBHiR/4b;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.215.182; helo=mail-pg1-f182.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtrqf3nK9z3cVK
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 21:25:34 +1100 (AEDT)
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so410397a12.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 02:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935132; x=1798539932; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=grBXh75pw18ppX1st2mxEcrUEs5MeY6r1/IAefm7WcY=;
        b=KBHiR/4bC32W3gVPFhK5c8eOt/PovnqTmeTob/U8BxIpVdXDeubV8Py9EbL2nItpqB
         Mw3lmkTj6oA+urgj5i0azz9MJ2aSpqTNY/O0zKL+eY6AC3rEXqUn+4yZj/UMfaLuGuR3
         /h9opkL3mUngj+HEdchCem5aJa+EGpdRikj4maAZUimg5ps4sqjH8CXL5E1Dt3vduoCs
         DL//yrYHjmbNTbYEhwdZpDhNqLYfBtw/eh2GRFM+gqt3JUBFo0vNUFne/RNajmmMm1wS
         pS9WTRiIwxYISHbxeGPvHlCDpgXQFIi7BjdMDvZ6BNY27PIuN5cIS574LLEdLV8Iophd
         +AvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935132; x=1798539932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=grBXh75pw18ppX1st2mxEcrUEs5MeY6r1/IAefm7WcY=;
        b=vO4axh5iakNwDVMqRSqfKDTKFEXFNh1uwG8gJR8+Z9CROtabuSVGY0+GKil2AJHRna
         3Nb5HEh0yXfxdO4831osMLAbJu+FvgJy4hZRB++c8NYygOQkSE7y9RTzSzxUF4T7WI9R
         GX+9VKLsYfvfd+bhAb1ILZ4uZbS6DLJ5nV+ZLMFff2nMJVYkaIh9NMoDAxYTCYL8KwCg
         jPYNs1zhbPazCmF19UC0cQRoJt0sGpjEWC/zSXPqR+RHMKXqkoAZhFv9bEReJeaMFK/X
         zdWZ0MBKXv/iP8qSDTV6RnRUhHlPP387fXsTAiDi6SL/i7lhelfwiic6hphYm1Vi9qEi
         gwdw==
X-Gm-Message-State: AB4q+uHAxma6i/dDxrgUbNoFumRAY0NBrOSCv5Acxq+/V+TM5Q0K/IhQ
	ov1A+IwMQpMsv2UnbVemoVyM0RLyZLHWDYEOTBAL+ihVO0kcc4xEHhjNsqGVzQ==
X-Gm-Gg: AZFdTZdz/opO2KNo+h0FYWng8+BcscC+Vbypeh1kJa2QzqtyMuoX9SnzqnI1N+vS6fp
	/1JR8wXcCteloF3nKI7fCaYhSK/1K1hwnL2m8C4+icKYryMrtXrTHw1PwNz8XrvAwKRQEpcuhmZ
	yRRujC7SCg3ob6Ods5DgVydfQv1S1rU7vfCjbWExH453gZsEUJZk55EaIrr5w9QqfW3G5jw4Uol
	I1B2+ZW97ksm0QVPL+oSyAkHgmVAdb1mKvpD87HOgPdzJBwXCM3AHvhADDNw8E3oMePpQDDvpzk
	YYo3XAtFvdoJx7uXFxWC1fEGdKJMnkKIp/KQGrlVBtNi/d0HZRb9Ey3u3OmCyzo84a+XT5AhQxi
	gR+oqWeAcD3OeHPZZibF0fKRBGgYKAQlLfPjP2NYDBdK8TbaFFkCamyeLtFweb8rAi107IpnaUa
	9JEtuQVm0PPVkIvMz4PEscONE00tKPWTMnkp5d9u+29yYSNpNtWE/Hid7Pyn9akQNJIoWM0EH5a
	d3baX9Gx+ed+W67/k17y9FSqs4GsFSHYJ69/7hjCu3y2YA9fAoyvQQF2UCxeViVFHr+g8WCckY7
	VD0Pbdz56LnqiWQlUAhszrWEKAmDKtRgvGoXB+hXOg+JBU5gNWs18/6PxRj2eEIY8/aIVnRxU3Q
	B
X-Received: by 2002:a17:90b:4f44:b0:3bb:6668:32b1 with SMTP id 98e67ed59e1d1-3bbbaeabc73mr938343a91.5.1797935132060;
        Tue, 22 Dec 2026 02:25:32 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.25.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:31 -0800 (PST)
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
Subject: [RFC v2 14/15] pseries/papr_scm: Drop the lockless list_empty() from the MCE handler
Date: Tue, 22 Dec 2026 15:54:01 +0530
Message-Id: <c51cadbf6f14b57a0ac427542796e27e367fadf6.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797933993.git.ritesh.list@gmail.com>
References: <cover.1797933993.git.ritesh.list@gmail.com>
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

handle_mce_ue() checks list_empty(&papr_nd_regions) before it takes
papr_ndr_lock and walks the list of nvdimm regions.

Since the walk which follows handles an empty list anyway, we may as
well drop the list_empty() check. All it saves is taking an uncontended
mutex on a path which only runs on a memory error. So it should not
cause us any performance problems either.

This also means that the list is now always looked at with papr_ndr_lock
held.

Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr_scm.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/papr_scm.c b/arch/powerpc/platforms/pseries/papr_scm.c
index 0bebc7e90081..b9efdb667740 100644
--- a/arch/powerpc/platforms/pseries/papr_scm.c
+++ b/arch/powerpc/platforms/pseries/papr_scm.c
@@ -1332,9 +1332,6 @@ static int handle_mce_ue(struct notifier_block *nb, unsigned long val,
 	if (evt->error_type != MCE_ERROR_TYPE_UE)
 		return NOTIFY_DONE;

-	if (list_empty(&papr_nd_regions))
-		return NOTIFY_DONE;
-
 	/*
 	 * The physical address obtained here is PAGE_SIZE aligned, so get the
 	 * exact address from the effective address
--
2.39.5


