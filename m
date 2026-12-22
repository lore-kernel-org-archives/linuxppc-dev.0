Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FBA606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=he9zI+9G
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtrqG19dhz3cFM;
	Tue, 22 Dec 2026 21:25:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1029"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797935114;
	cv=none; b=mrIQQ21eBZXYgg3e9h/z5n4L6fsA5+eZbWBXEI0VnW5OtJCSvwuJKe7syWKM1WkaBAT+7ooM+7/UBmBdR5YDTvvsqEsLWOvVEjmrYGQI7Xo7+guRN6/NpslAKIfGZ4OBw7IKGZn5Sed+Lthidic4WSE+F+Pe+i/godwJvmyPF9FeYRO52gHgDpAPCjOUjjbO74URHnPnPP1akGeelOhOX0Y/fizV5k55FgtxR2TAV65dxa96Da3rcjBMu3R+o+hfWi6AUS80+MBGsKIHMdn8db8k1hIUiAKQO/i0v/v8Q5tiv+Kk+/Q5N9MDeUakz4N61yirGx+sF9875G+dLNnIaA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797935114; c=relaxed/relaxed;
	bh=zCuDXdfHR8mls3FLGsSQ9SgDdEWE40Lk8EXSdGfrSiU=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=gvVyP0JV9oe7LoZSkAwtgUgBTcGJJ+gXRQzytwxidS8L03ZT//PkWWrlqHAw21xgdzpfKVMgTdmKqEigCFKtsk6xDocHRLJ9/2MaWP3Syv16wIuZ4yj0qfY2QxW2koW6O7EG5IAjBaqBZ6VPC5toNhc3NiwvdYLM4J4AZWCzRm/A7XwzQgWuTFFQteoU8iyzDR11QV+4eqDQjB+ssjeIHP7OWWIdPgDFfiS6cU3/sgHqobvJg6xvTiiBzJ5KzX0uHrMyaGbgRN13Xr1VLZTTOTnmQxrwVIrjhImbn2ufzA8BGT5oXbBghMXWVAPHmU0zGF2SCwE3/4muR/VgVudcTw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=he9zI+9G; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1029; helo=mail-pj1-x1029.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=he9zI+9G;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1029; helo=mail-pj1-x1029.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com [IPv6:2607:f8b0:4864:20::1029])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtrqF47trz3bfG
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 21:25:13 +1100 (AEDT)
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so359892a91.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 02:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935111; x=1798539911; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zCuDXdfHR8mls3FLGsSQ9SgDdEWE40Lk8EXSdGfrSiU=;
        b=he9zI+9G2aqVYrTgQ6ygu/h/myjCj09/nFXwYBBPcYnnLlvBylp14PfnlcTRnpOAhl
         m0BQqJO+/QL4OfPNlEJEyB2tgDg+Ie7oHfy+XmyORRoCG1S8telsp3Dcio+UR5qEkxck
         3/y9+EJJC2j+ESSbH4XZGPX/58ZC9IX3J1oOlixN5Cs62112TsKdfDBN6BLPk6Bcpv3+
         n753YN7ctMgdrlurrg5UuvhbgH7C1QTDURQYLRUBoRdma4VMWDMvT5RYn+rg0WepwR0+
         DZWwf3eCOMhwerQBj12flyZwMy3xbGpNFCHNMwJyOmzlrKTORzg3qq1YqrTavsFIygci
         exXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935111; x=1798539911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zCuDXdfHR8mls3FLGsSQ9SgDdEWE40Lk8EXSdGfrSiU=;
        b=l/IgLvWngD63syG/wMu8QIt3m5b86lwbNH51J2pCQlpjqbi69WG5i9kkJ3LfWwyuFF
         Wv0YFeDxdVMGZhFF5Ffa5yfyZZJwN1I3P/u2UVr5chCSsyeVmKN6rONdKi14b52k5vuw
         g+yJg2VjvetIgxcea2iC5LjQUghuwFKOpNuVvfly/zebKSEPR1JqeqbBRKecHLFTWmK1
         PwgRy/TF5GSjsO1UeU/Sd0/gQCzm//bdyTvxA7Mq+Zo56UilUn8eZh5rB57ry7FIoZtE
         ZHElR/sUuq3O3osgupkHiOzR4WgGtH/nkQrgx1E9fyG3w0RITPeoCZTDgu60huqWF7fG
         /n2w==
X-Gm-Message-State: AB4q+uGeRWtbR2dP+Fy9ArYeFYpsvkrVE7xXC1roalpZfVtOsVArzbZO
	e8I7TuR22SueWfeddKJnF6N08gdqPlwtPEoxOqcJCOg4wbOooIw6XvngabZ5rA==
X-Gm-Gg: AZFdTZfZmAivBhVrOiKcJw45/gTI6zlXvmkJsgCkp/NQj+6inlo1F7EIPzcmO1gOqOM
	6wmoKPAUL79uk2nkvskfH2DY45W24ErfLZHAJ744ugI2HT4PkEjFxjx01oY6aNyTL4s4Cn4YK3m
	yKjUndpqZw5lpxkT8+JWL/IzaytJEuuDVZeAKwmzLKXRUz2X+Dp8ywRGzEvD//i3AOhKvFMo7sW
	J0x+RAhBxqaFEqgXtaRJ4yQZlDvnK/e6DQGamEmrZotUwwYMEBLs4Ykxkb2cwpP5ZNCGku72Q8g
	0DTCw2vgREybIL7JLS6GALS0t940j988XxiR2w/wzsE4NpA2r+2ZwmiNLXevwmBbDKl4pDr3lEd
	K5w/GFKQ8CdQ9WvcyaHkio6zhEgJ7cv1CbMLOnHQNiy5f+20ziwrbhQuO7hzWa4tv6EjFrmhj/b
	icEIkUHmzdb7Ass+TIn57xqze5Rrtkta2DqQRCKVrnzKNP+lMHyDqDv6OmuCrR6kq3+1LOZKLE5
	WCiBOa8lNRvHgIryKye6seU52s30m9iOlQGi4Zq015IsA4qprRl8JgSliuRYey8qduqHcazOhHJ
	RDK5/1TdrZ8bi94Ufv6VwwewACangUt5SRxckSsOJyimpTUJ3jKvJDw=
X-Received: by 2002:a17:90b:3d8e:b0:3b5:dd3e:91a5 with SMTP id 98e67ed59e1d1-3bbbb4a13b4mr1514533a91.33.1797935111329;
        Tue, 22 Dec 2026 02:25:11 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.25.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:11 -0800 (PST)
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
Subject: [RFC v2 08/15] pseries/papr-hvpipe: Hold the RTAS lock for ibm,receive-hvpipe-msg
Date: Tue, 22 Dec 2026 15:53:55 +0530
Message-Id: <744d40facb61f7b1fca6f07abde95344cc6ed21d.1797933993.git.ritesh.list@gmail.com>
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

ibm,receive-hvpipe-msg has a lock in the RTAS function table and
rtas.c expects the caller to hold it:

	/*
	 * If there is a per-function lock, it must be held by the
	 * caller.
	 */
	if (func->lock)
		lockdep_assert_held(func->lock);

The driver takes the lock for the send call but not for the receive
call, so every rtas_ibm_receive_hvpipe_msg() can trip this lockdep
assertion.

Fix it by holding rtas_ibm_receive_hvpipe_msg_lock for the receive
call.

Fixes: cebdb522fd3e ("powerpc/pseries: Receive payload with ibm,receive-hvpipe-msg RTAS")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/include/asm/rtas.h              | 1 +
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/arch/powerpc/include/asm/rtas.h b/arch/powerpc/include/asm/rtas.h
index d046bbd5017d..3883fcfec2fe 100644
--- a/arch/powerpc/include/asm/rtas.h
+++ b/arch/powerpc/include/asm/rtas.h
@@ -527,6 +527,7 @@ extern struct mutex rtas_ibm_get_indices_lock;
 extern struct mutex rtas_ibm_set_dynamic_indicator_lock;
 extern struct mutex rtas_ibm_get_dynamic_sensor_state_lock;
 extern struct mutex rtas_ibm_physical_attestation_lock;
+extern struct mutex rtas_ibm_receive_hvpipe_msg_lock;
 extern struct mutex rtas_ibm_send_hvpipe_msg_lock;
 
 #define GLOBAL_INTERRUPT_QUEUE 9005
diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.c b/arch/powerpc/platforms/pseries/papr-hvpipe.c
index 8f9a7c11ae16..4151ca345d6d 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.c
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.c
@@ -222,7 +222,9 @@ static int hvpipe_rtas_recv_msg(char __user *buf, int size)
 	 * so that pipe is not blocked - this func is called
 	 * with NULL buf.
 	 */
+	mutex_lock(&rtas_ibm_receive_hvpipe_msg_lock);
 	ret = rtas_ibm_receive_hvpipe_msg(work_area, &srcID, &bytes_written);
+	mutex_unlock(&rtas_ibm_receive_hvpipe_msg_lock);
 	if (ret) {
 		pr_err("ibm,receive-hvpipe-msg failed with %d\n", ret);
 		goto out;
-- 
2.39.5


