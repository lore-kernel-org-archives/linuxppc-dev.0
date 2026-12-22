Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5F9606A33A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRTqvO8A
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtrq35ybvz3bb6;
	Tue, 22 Dec 2026 21:25:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1030"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797935103;
	cv=none; b=nrkOtkGS8VMaYxExdqQFe5+lNyu8/LZp51bpT2fjE9YZvcMu+m2lUhjLltcL6jgjq+q+7ixlJ7FZeuzzOi3cAinOjZ5GVcpyKqTE3tYGWKLiX39mSk7TMANzboo5xrEgygysflq1FjQMqZX0022QG0H5+4E4rnR4g77qUsxrO48cfU8xWjsCIlythYuNwSVyyXqRQ+xQBdUyMNvdeHCRK9WzAn6zaJeFrQF46mg3ZpBDhbHqbp7BnjU9IG1vabNgcT8XEwUP4o0C9Mna+IUXRGGscAP773gMkdz97/G8lT5zG1lHYdZfQ2b55MMwsUyNSiQ01EIg+hqL1vMxKc2RpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797935103; c=relaxed/relaxed;
	bh=AWGnhN2aJcq5EU1BWNDIynxlyBNCiFyfQa/m9LulSok=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=n4mJHMIx7UeIH57Sb80q8bjgpzJqpA5dCYqgRkqEdlR3L+kJAxgDVUagmi8VJVVh735JvR8yQ4RZBhdZOrWnKnpYSRsQiHjnq7s/boXQROKemINCmwukDjwZdinwZ84vICgE0Szf9YpwvV3tu6hnDrGbW65Fx3rZNBLYkypwSgGpD6TPvMOlwtP+wEwEMJY6t3lbFE4NnjqMVRwq1uei1/MWB8KD0dVxauIRqZZHG7wbfJd1HQTfYdlKz6YoxVi/h6i6QUDzr6NAtNSFKZoQqljObYQMM620K9ELoRZ0G4sp06cAq8jaUFsvrrkAbeqLBxtk6rNLwHo7S1RCxxHYFA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRTqvO8A; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1030; helo=mail-pj1-x1030.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRTqvO8A;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1030; helo=mail-pj1-x1030.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1030.google.com (mail-pj1-x1030.google.com [IPv6:2607:f8b0:4864:20::1030])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtrq30gQJz2yk0
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 21:25:02 +1100 (AEDT)
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso270963a91.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 02:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935101; x=1798539901; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWGnhN2aJcq5EU1BWNDIynxlyBNCiFyfQa/m9LulSok=;
        b=yRTqvO8A6a+thX4gr93NBBEBQMT0plLkqlACOvyncRmUgDn0sevsBXTbzzBKkXV/ts
         Dz9CZ130jftDUHfjRmHDf092Pr9+tpg00qUxre2670OU36wFPB+Xg3tMf/78mAA/BLsb
         CyRgnZCvTqbczj+JcZmm5I+93WQJIoJVERZeaJOcsBIgm8jflDegQyk5mZ9XGFa1/xtX
         S2fOcZhDp5Jf0Ju7l4bZtqleDPUiAvKClk+ZRfIR7R6mxr9qQhIcLmduWNDdrQncH+4z
         WwbODo5C9slfmY7JRP4U6Ggx76iPx8+kzgYwK5mAdm6dPvykJsnLUhG4eI6gfCxPnb/z
         jGAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935101; x=1798539901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AWGnhN2aJcq5EU1BWNDIynxlyBNCiFyfQa/m9LulSok=;
        b=tsAofuNF4V/02rImLhxWPe7uqjiHuSQWLMwwn6D8xti3Y/GrfgecmJPQd6pzScj6Fk
         TRx/l6YTlYq8f+wrGC78svdHRQmsZppr/po4hY6yqfSPnhwY6qzXjc7bQbAI/8E5M9o+
         4TpiMchTVcFWD6eoQWuevvVq/FanM+gNwZCwSuGfdcWlgfnCBh6b+LKqz9OYgBRLm0CS
         H24vqLfGqmmeP0cpNwkG1QbbtyOC2NjrvdMnTUhi7B+9YSqP9ceNlTqkKj+Vkg969zUB
         PVkvi7KPW70PqzTvsxPxftxFW2SRTfwnFa6xRbCIcArtkvlAtYUcA5oRZbQWr4vVqclJ
         LQ6A==
X-Gm-Message-State: AB4q+uHGHwV4qOgPQC31tzAv+VsYycvbNojKSs0RVcKcx6qR5CqMF5tf
	m3QuCA4T6uRGfGzCVg/LtXeErFVD7Gt5gYebu/RaFdaEDlEB23TGLs0hbjMb8w==
X-Gm-Gg: AZFdTZeSw2PHFe1nN9EH/kLaTqZyZMPzUX+BLEhOKRHepZB6FfAW4N98FRTn6GiqADD
	7q6bgT10Kf8QGngHB/2Y2LZp3B0mXwPaYW77m2/DMAZrC0wj2QUfeEHFPp8UiH69k+BsfMjCGHs
	tIe6hrUAgYaSrDPQQgCddB2U3609BKeZLb2KXInOfrbfyQK4RayFa9gcOjUniICIQBE+TQXEySV
	O1khoaqJK0UU0S7K2Wkeb5tT49VP2i/Uauqt490k6Xo8sj8rV8F33qpkmdj2Mi45QCTjONZ2uNx
	W+VtrxgwrFsqTj4bqC5ppbsh71AgJyQ4ssm/9g/8ROSTH2O4SPGB0PU+3LkiSDkj9VsmYtbzyOj
	qteJBU8BUwP/IcI/H1xznQsGMwM2d/m2NTHhlXV64UwD1yPjrdQaYlpJ+ZkR6QJDT//0Gnk9tbx
	0iPMRSkEIdLdUsbil58x7eFuo5LIhqvfQaUVN7FFAStsJbrEtufx/oNYnGyinbGFCGB3+7kGMV3
	2PY49KwJECud5lyXG4p/rgThG0eEVFzf4Nfc7wY0Wdf7rt5EqR1NNgmeHU+qLXu5eLeffKs/xdP
	/Dc95647roIMnCBIhOVF33CgxvL9wv668Kc1T1ZHqjmLEWcGSxNU7d4=
X-Received: by 2002:a17:90b:3d89:b0:3b4:1926:9eb5 with SMTP id 98e67ed59e1d1-3bbbb486d10mr1372821a91.10.1797935100920;
        Tue, 22 Dec 2026 02:25:00 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.24.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:00 -0800 (PST)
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
Subject: [RFC v2 05/15] pseries/papr-hvpipe: Check for NULL return from get_pseries_errorlog()
Date: Tue, 22 Dec 2026 15:53:52 +0530
Message-Id: <6fa3a7ba127cd175d80ce29fcdf29122552ea2c1.1797933993.git.ritesh.list@gmail.com>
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


