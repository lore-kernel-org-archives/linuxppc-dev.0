Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E443606A31C
	for <linuxppc-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NAuUjkDf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jczxZ33l2z2xVY;
	Mon, 30 Nov 2026 07:57:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795970413;
	cv=none; b=AB8qZFiU9xEM8SqKv9itxvDf9GYV7+cj+LMYvc80yuLnoUCVukkd/F7kyqIN53l/mY8Guekkra0hlMGUfgUS+GYveGYImNqgIcsXg3V1fCjqXSi3xFKZ3nH7T7X1Tg9pyIgy49wJLdMilBAuUCSkmN0chBC2QvvMcUyJxaFdOyeR/c5NrXg8Sm3S6MwCi/uJFIMqYd4yUbtjZ8iAl2PKhma1ys6kxyrSz3N6Aur9dJ4CU2qFPNN1dHjaPSyyrdMqRFU4Xqsxu8alAZtq54CWD3yCoTJUpy7+lOPO5YsjAH7evpauMRWzIfjGBWhjzQW20R+v8G223n/kwXlCm1GZHg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795970413; c=relaxed/relaxed;
	bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ICa/WmvDbLNbQD3urymvifCIb73sjBFmX3To+oVbj4/bJd+s/PU95+fBFVetj9Ech89kJoffiTKficpI9sgqC0aPDjR2uU2vge0C1oSgCDDZviIPH3vr2NoUrC8b5sBUMNKQbOw/szpkbf1unqD2OwkrWk6Ka80JjatoV8DZPJGz64TauKvbXb/DdZq9pwj8FqYNnBkrsQiIncE+MJ6JzTgOSC9fudN6Uw3AffhCl5wkrxO8ozEWSk0eG41H7F1uqSVSxvKYyv7DaHRoLZL6STSn/SAnRuqc48ZK3/H2gGn4BGuF3hBGAP7taXewzbOYX/D9N8rF73Rn7c7bmXLiYg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NAuUjkDf; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com; envelope-from=tanishdesai37@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NAuUjkDf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com; envelope-from=tanishdesai37@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132c.google.com (mail-dy1-x132c.google.com [IPv6:2607:f8b0:4864:20::132c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jctDX0SqKz2xGF
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 03:40:11 +1100 (AEDT)
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38699cf08dfso12831449eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 29 Nov 2026 08:40:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970409; x=1796575209; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
        b=NAuUjkDfIhUedXp3ktI3TXuQsnlTtSNfThLrMfCVxDr+QrJVMyMRZl6CBgMgUwm7Ih
         SEWRWwouE/3FMttetK3TYr0QGid2+9zAf1CFNB6ZjmjgW6TPk5CSJimp0klQgKWcTCk0
         OgClrP1bnsLv564OxrKrvRXX8Kp1uvYOMOC2t5SLmtZfvuXK7h8LPfICV21mSqCHbSBQ
         2Do/hedGpkF8SvtfSdjZHQeVxxwKtqCDsby+HSPHmnGhzoHXBx101227RbmHaqPOsflp
         VjgNESUpoDc8uprOHTTYOssmYxVU/PYQ6mUkfesZjt82dbuq8UYyLKdvBYlsjJDxu/qT
         YBfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970409; x=1796575209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
        b=E5C5Jfih+YLTTQXl2e6fEd5RjuG82Py4GzSizVKFQa5Vd1yrdr8niXbnBQObA9M6Re
         GEH01Wa3VgTWZ8c6CkojkQkzB/C0EIg5EBoz9TGZNDsfzVN5SQsAdDVKhTDtj/+fepxF
         cGLydXJ/gMC43bczjtgL7RSa/kxE64QX5Ckkq9XZsjncv4Isd3XuXxbFh9r5fpUGkXYl
         25t2DNdCGRXuqpmXJAe2Jn2ytF5S1EszUY9RXgYM1Z/GhQxqzDCc+N5b5CCZ2lHrehPR
         VlVdRlOdNp+/2z+Xsi/F7MLDMuIc88qwvHFVLefMlj/DWz8w0yXguFNg9e1XKXWTSROM
         K/6A==
X-Forwarded-Encrypted: i=1; AL+hErFkgqwqJuRx4S4916DWpS2iRYzYJY5ayZztp0IFUh+xM5kyyAzhOyWUbXu2kEU74SGns7EBZaZrNeFxgKw=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+S/54Caz+tIUdMOzCg/dTP4k73VqT9+1BOUO2QqDdB2KRD0kxv
	n3RYWQgst5oLSAJ5pvbEkOxpt2PPZMAezCeXi2aYD5TKXNO7eDw+1pT/
X-Gm-Gg: AZFdTZca0z1rfckfiIBCGS5c0fmpQvo/fn0In5DsDOwTs5l4lMjoeNswSBC2jjgLtlj
	rzlLxrmn1ABBeZivo5o0oESlfKcGUhPe8mudf3JNdUhsDOVEW8V+joxye3ehMQtqkESbx2hLyjL
	8DYpYoF5U3471RwZMfSikzhHQMAXxd2rWo6W5Wwx37bgWuscEHwrPqE3MBPjW3mcpp+JcKUhaMW
	oceXUpEUzaCf7sq3Oq0erZuwdfc+I3kC0CU8C+PPcOpOn26mHVU6Hy6VzN+NAHhuZ46BkoYjfcP
	/pmj5mtrVv197z/m3koShAmRTvsFumEcS/CnUsmVDvt7oa4EkfMGqXYptPt95rYJevuqAyCyUjo
	mDPO00xBtYkVyunQG0lLA+jHNdkVFdAE1tdVEAYB8vPfRJwJZ0/Yk1DD+zkwT5JqWMbR7JLnADB
	0yKH3+t6GQ8l2HkDUeZzsk03BbBnknbZzJqHdcJuVKAbsFypkQ5Iq7udLHhGstIgc7X/lQ6Tjxw
	3h+QU0gOtGKjfESuDekE8ETnPTamzRlin2+aGyl7knXNMUjfWz/VWWO9EWXn9OfcCJxexQYJFt4
	re85p33aQwv7IZIZUlL6sMzmptVrndaqH49ZFE/t0xOZYw7e1sDogRriplIPam2KCSkwOsuMcZ8
	YvxEtfb2LGY7SWVdG
X-Received: by 2002:a05:7300:1909:b0:383:f646:9feb with SMTP id 5a478bee46e88-3856c4b8304mr45182748eec.2.1795970408517;
        Sun, 29 Nov 2026 08:40:08 -0800 (PST)
Received: from dev ([223.181.113.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm51901718eec.17.2026.11.29.08.39.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:40:07 -0800 (PST)
From: Tanish Desai <tanishdesai37@gmail.com>
To: dwmw2@infradead.org
Cc: joro@8bytes.org,
	pbonzini@redhat.com,
	seanjc@google.com,
	thomas.lendacky@amd.com,
	ashish.kalra@amd.com,
	michael.roth@amd.com,
	nsaenz@amazon.com,
	anelkz@amazon.de,
	James.Bottomley@HansenPartnership.com,
	huibo.wang@amd.com,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kvmarm@lists.linux.dev,
	loongarch@lists.linux.dev,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	kvm-riscv@lists.infradead.org,
	x86@kernel.org,
	coconut-svsm@lists.linux.dev,
	joerg.roedel@amd.com,
	hmushi@amazon.co.uk,
	snambakam@linux.microsoft.com,
	dwmw@amazon.co.uk
Subject: Re: [PATCH 17/16] Documentation: kvm: Renumber KVM_CREATE_PLANE and restore the kvm_run label
Date: Sun, 29 Nov 2026 22:09:55 +0530
Message-ID: <20261129163955.17613-1-tanishdesai37@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261113002948.53522-1-dwmw2@infradead.org>
References: <20261113002948.53522-1-dwmw2@infradead.org>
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

David Woodhouse wrote:
> -.. _kvm_run:
> -
>  .. _KVM_CREATE_PLANE:
>  
> -4.145 KVM_CREATE_PLANE
> +4.147 KVM_CREATE_PLANE
>  ----------------------
[...]
> +.. _kvm_run:
> +
>  5. The kvm_run structure
>  ========================

I hit the same kvm_run label problem while reviewing patch 08:
with the original placement, the :ref:`kvm_run` in the
KVM_CAP_SYNC_REGS section rendered as "4.145 KVM_CREATE_PLANE".
Moving the label back above section 5 fixes it in an htmldocs
build, and 4.147 is the next free number after
4.146 KVM_SET_MEMORY_ATTRIBUTES2 in current mainline.

Reviewed-by: Tanish Desai <tanishdesai37@gmail.com>

