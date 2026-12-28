Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E62606A687
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 23:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cbAy6ZCT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jysYM47LGz30g6;
	Tue, 29 Dec 2026 10:12:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::62a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798499527;
	cv=none; b=YexNxC4k5UvU3vkkluMMvCbJ0JmEY5+++xxp4IBdV7ULTwbFEqArLIw5uZDc9gae6BjCl/2GEk7hUhLZku0oSWoOh5A0c5miS9OP9akGaTQYHohTu/efu87xeBlt9Hg4Lig4gwIeelvuivHqSQtr9nG72szPPYn4bqZuVbGTdylkn+Q+R3OetxQKcRfnx0M/U5kvyWFCUBJR3gEJleMzZM73o8mIV/K/DGIL+PwjdWAk4JUiQ43pS+ncYFlXILPx1pc/TsINA34oWbguAk76bh4jHNp87Shdz+X6YH4IqUyFhmFdF9Qh1BeShukg+VkKvrIBfFz0vEgVRNPXbvPw3g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798499527; c=relaxed/relaxed;
	bh=4oCmS0CzFtL6FM5wf9Vp0nkq+KaD9NJAEIOIBgD4PzA=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=HirXfTTY/XJkwPkOomT5fam0tYpuiLbugH8JvkiuyWPKMqO99nZ65XDmr+DCpuFBWk7uG/AOz0z49oAH+Y8MdCqX+KaFmwi1dLNTA1qTY2BERGXjAEgGFCHcO4Awm/FbR0siKUKj5Tb6FCeJZvN7VcH1doS7R3GP/gS2mi3dPnh7t+bdlA/0/f7uCZ1Ts9hmMIl76Xlbzb5H9J+CLth2GqICBbGFdEz4Qhhb7rn+o0yheA12oim2yD2HAjTPokW443FbWJsYQpnh47gGDtJbyito7pSFVs4Er+FstjmmIez6F1ryjG8DUSgvx3e9Q60nxc5gR98j3nk0hG7pG5V2Kg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cbAy6ZCT; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::62a; helo=mail-ej1-x62a.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cbAy6ZCT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::62a; helo=mail-ej1-x62a.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x62a.google.com (mail-ej1-x62a.google.com [IPv6:2a00:1450:4864:20::62a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jysYL3GYqz30fh
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 10:12:06 +1100 (AEDT)
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c598afac7ebso723467866b.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 15:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798499522; x=1799104322; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oCmS0CzFtL6FM5wf9Vp0nkq+KaD9NJAEIOIBgD4PzA=;
        b=cbAy6ZCTPHQBgqONuUI9hu7A6yWtv1+BgvXaupNiahfUCYfR3IBuxzatv7vqJE2IrN
         nokLz2w9U1AbBs8VDnVBY6+jUNDxjkjhbSnIMY2MO+EdnNo9nb4Uv24V1RDFMBEUqlQf
         XvMrfrRRUAnpUMzzV8X2wLOmx92PQkv7pHhEMNj1UZwlFW/yBya3rXohHg3G34rmeCtz
         UtNu8b0dlZZyGTBbLehZ6HYimrwd6Igx3Kv6DA+MFENszjM+21OM+nWf5uewH2iJYaUy
         G4nL72s5ICP6JQ+IrlK38OWakqKLrHQAGGWuIyVd4xfMVrQuEHwdQLFEHsVv/vj+/2gq
         j4iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798499522; x=1799104322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4oCmS0CzFtL6FM5wf9Vp0nkq+KaD9NJAEIOIBgD4PzA=;
        b=vGeFCfFbuvsfmTnQ2Ykimu5v/Z3hNHUIji+mxrDOPUErbRKs8/yIcvTBY+N5d1TyiK
         mjgXSisauygk+9GZ9HgYxILQKBqf8WeY573BO31Rb634ff04Nk/VkMmkirQQzVBrCIPn
         1xKSTQieYp5AhAeOsqKT3OpghV4IKhtbDMO04mKgMJrkAnxWupFnFSyPjZrjQbyNAwCE
         UbRm6vgKRo8pe+RonD48ztWpZQSOpQVXPbkqXytdkCp3cLhYz2yOY/xea1+g9BoZcmIT
         qfENM/G5TQmEPHbAorTQuw2ZFV4ECnAiVOAdKXhXrJpPAqs49YiwFRck3r2B+E3UzLeM
         tCmA==
X-Gm-Message-State: AB4q+uEMbA0zrTAsaWXhbyC7aKojJACcBecKU+PzG3BZaJCp1/o4eUat
	/I36CyQ6jNiErr4ysSz1bX0syqfpD9Cv0ZxsFzlYy1uat4+xX8j5YB6b
X-Gm-Gg: AZFdTZfjVYib5qOIVc06/dC2PcU4Q9dqoU6vBhM/oeWIOK7xOPp6HB2OsbuVL9gXPfQ
	r4vaBiEjictG1kuKJnsZeBmMlKG0AMs9OpTOxPA1OjbOKMutRYYizBbczhRTP7+2YGn6cKErWow
	oGz97THsj5Gv5ilvUgTXWhCd6byiEMnpJ/lEOl1Y6FJsTRQIM9MbIAMLnFeq+A3iVwtL0y6ItGl
	SeBxObsF0mBSzl4sI54hkdwbl0TL+icBEmfqXNIuq4TUTHfIpf3ySDiPDjPYLSM9PVv6b61y69+
	NU1SRrhtVj4cTHkqLuNSbFayXgo8CtaCETXN6Rx3mD59Z5z1DHrvs0iljPsLN30v3AVl5rWbGiL
	FfJe1gdmAw0Wu5RKYRrLkKF24joSRt8/1b52vqHdxVZMFAHvFA+EK5gOFQGGn4oOcvlLrYa5/a7
	bl+/WRYr2RyAgFVH2M6b1DPkn26gUOqXjh+j2wwjXAklFNj+lxBd5qpvGcemDtiL7snkv6CTTTo
	4z2fzRnDBeSAZlRMzV9YFDEHpa77F0ABHuReG2K8e93Tkq0yicY5xQxyOU4xF7v3dNkjscUSiDQ
	9tNqhgQ9YBm7rARwA+I2HET5VR2DRegGxCImll4TYCrAOwraXOUOsuEe8rcNk28UpV4Hsx/3RSk
	HYXU1YiDgfdRZG22b7cYKJJ4MrTXDWRTO/BKR6JvTJQCWCvG8jzowNHHyhoKx5t3UP/gGzutq1V
	blkPqKUMQsj+QerznO6EEd1izN2KlsgrDjA1Okevd5qEUKvB71l/B7USgc4SMGcw==
X-Received: by 2002:a17:907:3e1e:b0:c59:90be:18a4 with SMTP id a640c23a62f3a-c59ea5fbdf1mr1130202066b.7.1798499522328;
        Mon, 28 Dec 2026 15:12:02 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a41ce89bfsm248350366b.75.2026.12.28.15.11.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:12:01 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: bpf@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Hari Bathini <hbathini@linux.ibm.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf v2 0/2] bpf, powerpc: Fix two PPC32 JIT miscompilations
Date: Tue, 29 Dec 2026 02:11:48 +0300
Message-Id: <20261228231150.734223-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228221547.711994-1-utkuerol71@gmail.com>
References: <20261228221547.711994-1-utkuerol71@gmail.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two cases where the powerpc32 BPF JIT computes a
different result than the interpreter.

Patch 1 removes the merging of a register MOV with the ALU instruction
that follows it. The merge misses several conditions, one of them being
that the ALU instruction can be a jump target. The register then holds a
different value than the one the verifier tracks, so this is the more
serious of the two.

Patch 2 masks the count of 32-bit shifts by register as RFC 9669
requires. It is the powerpc32 counterpart of the powerpc64 fix:

  https://lore.kernel.org/bpf/20261228182723.664809-1-utkuerol71@gmail.com/

The patches are independent of each other and of the powerpc64 fix.

Both problems were found and fixed with the assistance of an AI coding
tool (Claude Code). The patches were tested under QEMU only, not on
powerpc32 hardware. Reproducers are available to maintainers on request.

Changes in v2:
 - Patch 1: drop the changelog sentence claiming the merge could be
   re-added with the three listed conditions. As the automated CI review
   noted, those conditions are necessary but not sufficient: some
   emission sequences (ALU64 BPF_MUL by a power of two, 16-bit BPF_END)
   read dst_reg directly, so the merge was wrong for them even when all
   three held. No code change; the patch removes the merge entirely.
 - Patch 2: unchanged. It is kept in the series only because it applies
   on top of patch 1; there is nothing new to review in its diff.

v1: https://lore.kernel.org/bpf/20261228221547.711994-1-utkuerol71@gmail.com/

Utku Erol (2):
  bpf, powerpc: Do not merge MOV with the next ALU instruction on PPC32
  bpf, powerpc: Mask the count of 32-bit shifts by register on PPC32

 arch/powerpc/net/bpf_jit_comp32.c | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

-- 
2.34.1


